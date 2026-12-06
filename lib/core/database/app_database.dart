
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'pokemon_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    PokemonSpecies,
    Pokemons,
    Types,
    PokemonTypes,
    PokemonStats,
    Abilities,
    PokemonAbilities,
    Moves,
    PokemonMoves,
    Evolutions,
    TypeEfficacies,
    Favorites,
    TriviaResults,
    TriviaAnswers,
    AppSettings,
    SyncMetadata,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.defaults() : super(driftDatabase(name: 'pokedex'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.deleteTable('sync_metadata');
        await m.createTable(syncMetadata);
      } else if (from < 3) {
        await m.addColumn(
          syncMetadata,
          syncMetadata.lastErrorCode,
        );
        await m.addColumn(
          syncMetadata,
          syncMetadata.lastErrorMessage,
        );
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');

      // Recuperar sincronizaciones interrumpidas.
      await (update(syncMetadata)
        ..where(
              (table) => table.status.isIn([
            'running',
            'waitingRetry',
          ]),
        ))
          .write(
        const SyncMetadataCompanion(
          status: Value('failed'),
          cursorOrOffset: Value(null),
          lastErrorCode: Value('interrupted'),
          lastErrorMessage: Value(
            'La sincronizacion fue interrumpida',
          ),
        ),
      );
    },
  );
}
