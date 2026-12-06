
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pokedex/core/database/app_database.dart';
import 'package:pokedex/features/pokemon/data/dto/pokemon_catalog_dto.dart';
import 'package:pokedex/features/pokemon/data/mappers/pokemon_mapper.dart';
import 'package:pokedex/features/pokemon/data/remote/pokemon_remote_data_source.dart';
import 'package:pokedex/features/pokemon/data/sync/catalog_load_store.dart';
import 'package:pokedex/features/pokemon/data/sync/catalog_loader.dart';
import 'package:pokedex/features/pokemon/data/sync/detail_sync_store.dart';
import 'package:pokedex/features/pokemon/data/sync/pokemon_local_repository.dart';
import 'package:pokedex/features/pokemon/domain/catalog_load.dart';
import 'package:pokedex/features/pokemon/domain/failures.dart';

PokemonDto createPokemon(int id, String name) {
  return PokemonDto(
    id: id,
    name: name,
    speciesId: id,
    speciesName: name,
    generationId: 1,
    types: const [
      PokemonTypeDto(
        id: 12,
        name: 'grass',
        slot: 1,
      ),
    ],
  );
}

class FakeCatalogRemote implements PokemonCatalogRemoteDataSource {
  bool failSecondPage = false;

  final List<int> offsets = [];

  @override
  Future<PokemonCatalogDto> fetchCatalog({
    required int limit,
    required int offset,
  }) async {
    offsets.add(offset);

    if (offset == 1 && failSecondPage) {
      throw const NetworkFailure();
    }

    return PokemonCatalogDto(
      totalCount: 2,
      pokemons: [
        if (offset == 0)
          createPokemon(1, 'bulbasaur')
        else
          createPokemon(2, 'ivysaur'),
      ],
    );
  }
}

class FailingCatalogLoadStore extends CatalogLoadStore {
  FailingCatalogLoadStore(super.db);

  @override
  Future<void> markSuccess(DateTime now) async {
    await super.markSuccess(now);

    throw StateError('Fallo durante la confirmacion');
  }
}

void main() {
  final previousSync = DateTime(2026, 12, 1);
  final currentSync = DateTime(2026, 12, 6);

  test('Una interrupcion conserva el catalogo anterior', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final repository = PokemonLocalRepository(db);
    final store = CatalogLoadStore(db);
    final remote = FakeCatalogRemote();

    await repository.savePokemon([
      const PokemonMapper().toEntity(
        createPokemon(1, 'nombre-anterior'),
      ),
    ]);

    await store.markSuccess(previousSync);

    remote.failSecondPage = true;

    final loader = CatalogLoader(
      remoteDataSource: remote,
      repository: repository,
      store: store,
      pageSize: 1,
      sleep: (_) async {},
      now: () => currentSync,
    );

    await loader.load();

    final first = await repository.getPokemon(1);
    final second = await repository.getPokemon(2);
    final failedInfo = await store.read();

    expect(first?.name, 'nombre-anterior');
    expect(second, isNull);
    expect(failedInfo.status, CatalogLoadStatus.failed);
    expect(failedInfo.lastErrorCode, 'network');
    expect(failedInfo.lastSuccessAt, previousSync);
    expect(remote.offsets, [0, 1, 1, 1]);

    remote.failSecondPage = false;
    remote.offsets.clear();

    await loader.load();

    final recoveredFirst = await repository.getPokemon(1);
    final recoveredSecond = await repository.getPokemon(2);
    final recoveredInfo = await store.read();

    expect(recoveredFirst?.name, 'bulbasaur');
    expect(recoveredSecond?.name, 'ivysaur');
    expect(recoveredInfo.status, CatalogLoadStatus.success);
    expect(recoveredInfo.lastSuccessAt, currentSync);
    expect(recoveredInfo.lastErrorCode, isNull);
    expect(remote.offsets, [0, 1]);

    final rows = await db.select(db.pokemons).get();

    expect(rows.length, 2);
  });

  test('Un fallo al confirmar metadatos revierte los datos', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    final repository = PokemonLocalRepository(db);
    final store = CatalogLoadStore(db);

    await repository.savePokemon([
      const PokemonMapper().toEntity(
        createPokemon(1, 'nombre-anterior'),
      ),
    ]);

    await store.markSuccess(previousSync);

    final loader = CatalogLoader(
      remoteDataSource: FakeCatalogRemote(),
      repository: repository,
      store: FailingCatalogLoadStore(db),
      pageSize: 1,
      sleep: (_) async {},
      now: () => currentSync,
    );

    await loader.load();

    final first = await repository.getPokemon(1);
    final second = await repository.getPokemon(2);
    final info = await store.read();

    expect(first?.name, 'nombre-anterior');
    expect(second, isNull);
    expect(info.status, CatalogLoadStatus.failed);
    expect(info.lastSuccessAt, previousSync);
  });

  test('Reabrir SQLite recupera estados interrumpidos', () async {
    final directory = await Directory.systemTemp.createTemp('pok30_');
    final file = File('${directory.path}/pokedex.sqlite');

    addTearDown(() async {
      await directory.delete(recursive: true);
    });

    final firstDb = AppDatabase(NativeDatabase(file));

    try {
      final catalogStore = CatalogLoadStore(firstDb);
      final detailStore = DetailSyncStore(firstDb);

      await catalogStore.markSuccess(previousSync);

      await catalogStore.markWaitingRetry(
        errorCode: 'network',
        errorMessage: 'Sin conexion',
      );

      await detailStore.markSuccess(25, previousSync);
      await detailStore.markRunning(25);
    } finally {
      await firstDb.close();
    }

    final reopenedDb = AppDatabase(NativeDatabase(file));
    addTearDown(reopenedDb.close);

    final catalogInfo = await CatalogLoadStore(reopenedDb).read();
    final detailInfo = await DetailSyncStore(reopenedDb).read(25);

    expect(catalogInfo.status, CatalogLoadStatus.failed);
    expect(catalogInfo.lastErrorCode, 'interrupted');
    expect(catalogInfo.lastSuccessAt, previousSync);

    expect(detailInfo.status, 'failed');
    expect(detailInfo.lastErrorCode, 'interrupted');
    expect(detailInfo.lastSuccessAt, previousSync);
  });
}
