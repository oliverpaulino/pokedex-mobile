
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/favorite_repository.dart';

class FavoriteLocalRepository implements FavoriteRepository {
  final AppDatabase db;

  FavoriteLocalRepository(this.db);

  @override
  Stream<List<int>> watchFavorites() {
    return db.select(db.favorites).watch().map(
          (filas) => filas.map((fila) => fila.pokemonId).toList(),
    );
  }

  @override
  Future<void> addFavorite(int pokemonId) async {
    await db.into(db.favorites).insert(
      FavoritesCompanion.insert(
        pokemonId: Value(pokemonId),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  @override
  Future<void> removeFavorite(int pokemonId) async {
    await (db.delete(db.favorites)
      ..where((tabla) => tabla.pokemonId.equals(pokemonId)))
        .go();
  }
}
