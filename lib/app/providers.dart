import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex/features/favorites/data/favorite_local_repository.dart';
import 'package:pokedex/features/favorites/domain/favorite_repository.dart';
import 'package:pokedex/features/pokemon/data/sync/catalogo_preferencias_store.dart';

import '../core/database/app_database.dart';
import '../features/pokemon/data/sync/catalog_load_store.dart';
import '../features/pokemon/data/sync/catalog_loader.dart';
import '../features/pokemon/data/sync/catalog_sync_scheduler.dart';
import '../features/pokemon/data/sync/connection_checker.dart';
import '../features/pokemon/data/sync/connection_monitor.dart';
import '../features/pokemon/data/mappers/pokemon_mapper.dart';
import '../features/pokemon/data/sync/pokemon_detail_local_repository.dart';
import '../features/pokemon/data/sync/pokemon_local_repository.dart';
import '../features/pokemon/data/remote/pokemon_detail_remote_data_source_provider.dart';
import '../features/pokemon/data/remote/pokemon_remote_data_source_provider.dart';
import '../features/pokemon/domain/catalog_load.dart';
import '../features/pokemon/domain/pokemon_repository.dart';

// Base de datos compartida por la aplicación.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.defaults();


  // Cerrar la base al destruir el contenedor de Riverpod.
  ref.onDispose(() {
    db.close();
  });

  return db;
});

final favoriteRepositoryProvider = Provider<FavoriteRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);

  return FavoriteLocalRepository(db);
});

final catalogoPreferenciasStoreProvider =
    Provider<CatalogoPreferenciasStore>((ref) {
  final db = ref.watch(appDatabaseProvider);

  return CatalogoPreferenciasStore(db);
});

// Repositorio utilizado para consultar los Pokemon.
final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);

  return PokemonLocalRepository(db);
});

// Detalle: el repositorio expone refreshDetail(id) y la UI solo observa Drift.
final pokemonDetailRepositoryProvider =
    Provider<PokemonDetailLocalRepository>((ref) {
  return PokemonDetailLocalRepository(
    db: ref.watch(appDatabaseProvider),
    remote: ref.watch(pokemonDetailRemoteDataSourceProvider),
    onRemoteFailure: () {
      ref.read(connectionStatusProvider.notifier).reportFailure();
    },
    onActivityChanged: (delta) {
      ref.read(syncActivityProvider.notifier).change(delta);
    },
  );
});

final catalogLoadStoreProvider = Provider<CatalogLoadStore>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return CatalogLoadStore(db);
});

final catalogLoaderProvider = Provider<CatalogLoader>((ref) {
  return CatalogLoader(
    remoteDataSource: ref.watch(pokemonRemoteDataSourceProvider),
    repository: ref.watch(pokemonRepositoryProvider),
    store: ref.watch(catalogLoadStoreProvider),
    mapper: const PokemonMapper(),
    onRemoteFailure: () {
      ref.read(connectionStatusProvider.notifier).reportFailure();
    },
    onActivityChanged: (delta) {
      ref.read(syncActivityProvider.notifier).change(delta);
    },
  );
});

final catalogLoadStatusProvider = StreamProvider<CatalogLoadInfo>((ref) {
  return ref.watch(catalogLoadStoreProvider).watch();
});

/// Coordina los disparadores automaticos: inicio, reconexion e intervalo.
/// El pull-to-refresh y los botones llaman a `CatalogLoader.load()`.
final catalogSyncSchedulerProvider = Provider<CatalogSyncScheduler>((ref) {
  final scheduler = CatalogSyncScheduler(
    loader: ref.watch(catalogLoaderProvider),
  );

  ref.listen(connectionStatusProvider, (previous, next) {
    scheduler.handleConnection(next);
  });

  scheduler.start();
  ref.onDispose(scheduler.dispose);

  return scheduler;
});

// Estado reactivo de la disponibilidad del servicio.
final connectionStatusProvider =
    NotifierProvider<ConnectionMonitor, ConnectionStatus>(
  ConnectionMonitor.new,
);

// Contador de operaciones de sincronización activas.
class SyncActivity extends Notifier<int> {
  @override
  int build() => 0;

  void change(int delta) {
    state += delta;
  }
}

final syncActivityProvider = NotifierProvider<SyncActivity, int>(
  SyncActivity.new,
);
