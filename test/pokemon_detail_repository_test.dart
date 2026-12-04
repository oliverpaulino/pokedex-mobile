import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/core/database/app_database.dart';
import 'package:pokedex/features/pokemon/data/dto/pokemon_detail_dto.dart';
import 'package:pokedex/features/pokemon/data/remote/pokemon_detail_remote_data_source.dart';
import 'package:pokedex/features/pokemon/data/sync/detail_sync_store.dart';
import 'package:pokedex/features/pokemon/data/sync/pokemon_detail_local_repository.dart';
import 'package:pokedex/features/pokemon/domain/failures.dart';

import 'fixtures/pokemon_detail_fixture.dart';

class _FakeDetailRemote implements PokemonDetailRemoteDataSource {
  int calls = 0;
  bool offline = false;
  Completer<void>? gate;

  @override
  Future<PokemonDetailDto> fetchDetail({
    required int id,
    List<String>? versionGroups,
  }) async {
    calls++;
    final pending = gate;
    if (pending != null) {
      await pending.future;
    }
    if (offline) {
      throw const NetworkFailure();
    }
    return PokemonDetailDto.fromGraphql(buildPokemonDetailData(id: id));
  }
}

void main() {
  late AppDatabase db;
  late _FakeDetailRemote remote;
  late PokemonDetailLocalRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    remote = _FakeDetailRemote();
    repository = PokemonDetailLocalRepository(db: db, remote: remote);
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> count(String sql) async {
    final row = await db.customSelect(sql).getSingle();
    return row.read<int>('total');
  }

  test('refresh guarda el detalle completo en Drift', () async {
    final detail = await repository.refreshDetail(6);

    expect(remote.calls, 1);
    expect(detail.name, 'charizard');
    expect(detail.types, hasLength(2));
    expect(detail.stats!.attack, 84);
    expect(detail.abilities, hasLength(2));
    expect(detail.moves, hasLength(1));
    expect(detail.variants, hasLength(1));
    expect(detail.evolutions, hasLength(2));
    expect(detail.typeEfficacies, hasLength(1));
    expect(detail.species.eggGroups, ['dragon', 'monster']);
  });

  test('una segunda actualizacion no crea duplicados', () async {
    await repository.refreshDetail(6);
    await repository.refreshDetail(6);

    expect(remote.calls, 2);
    expect(await count('SELECT COUNT(*) AS total FROM pokemon'), 2);
    expect(await count('SELECT COUNT(*) AS total FROM pokemon_stats'), 1);
    expect(await count('SELECT COUNT(*) AS total FROM pokemon_move'), 1);
    expect(await count('SELECT COUNT(*) AS total FROM pokemon_ability'), 2);
    expect(await count('SELECT COUNT(*) AS total FROM evolution'), 2);
    expect(await count('SELECT COUNT(*) AS total FROM type_efficacy'), 1);
  });

  test('la lectura no depende de la red (reinicio offline)', () async {
    await repository.refreshDetail(6);
    remote.offline = true;

    final detail = await repository.getDetail(6);

    expect(detail, isNotNull);
    expect(detail!.name, 'charizard');
    expect(detail.variants, hasLength(2));
    expect(detail.typeEfficacies, hasLength(1));
    expect(remote.calls, 1);
  });

  test('watchDetail reacciona a los cambios de Drift', () async {
    final iterator = StreamIterator(repository.watchDetail(6));

    expect(await iterator.moveNext(), isTrue);
    expect(iterator.current, isNull);

    await repository.refreshDetail(6);

    expect(await iterator.moveNext(), isTrue);
    expect(iterator.current!.name, 'charizard');
    expect(iterator.current!.evolutions, hasLength(2));

    await iterator.cancel();
  });

  test('refrescar no sobrescribe favoritos', () async {
    await repository.refreshDetail(6);
    await db.into(db.favorites).insert(
          FavoritesCompanion.insert(pokemonId: Value(6)),
        );

    await repository.refreshDetail(6);

    expect(await count('SELECT COUNT(*) AS total FROM favorite'), 1);
  });

  test('un id invalido falla antes de consultar la red', () async {
    await expectLater(
      repository.refreshDetail(0),
      throwsA(isA<ValidationFailure>()),
    );
    expect(remote.calls, 0);
  });

  test('refrescos concurrentes del mismo id comparten una sola peticion',
      () async {
    remote.gate = Completer<void>();

    final first = repository.refreshDetail(6);
    final second = repository.refreshDetail(6);

    await Future<void>.delayed(Duration.zero);
    expect(remote.calls, 1);

    remote.gate!.complete();
    final results = await Future.wait([first, second]);

    expect(results, hasLength(2));
    expect(remote.calls, 1);

    await repository.refreshDetail(6);
    expect(remote.calls, 2);
  });

  test('refreshDetailIfStale evita la red si esta vigente y refresca al vencer',
      () async {
    final syncedAt = DateTime(2026, 12, 3, 12);
    final vigente = PokemonDetailLocalRepository(
      db: db,
      remote: remote,
      now: () => syncedAt,
    );

    await vigente.refreshDetail(6);
    expect(remote.calls, 1);

    final omitido = await vigente.refreshDetailIfStale(6);
    expect(omitido, isNull);
    expect(remote.calls, 1);

    final vencido = PokemonDetailLocalRepository(
      db: db,
      remote: remote,
      now: () => syncedAt.add(const Duration(hours: 25)),
    );
    final actualizado = await vencido.refreshDetailIfStale(6);

    expect(actualizado, isNotNull);
    expect(remote.calls, 2);
  });

  test('registra la ultima sincronizacion por recurso de detalle', () async {
    final store = DetailSyncStore(db);
    final syncedAt = DateTime(2026, 12, 3, 12);
    final repository = PokemonDetailLocalRepository(
      db: db,
      remote: remote,
      now: () => syncedAt,
    );

    await repository.refreshDetail(6);

    final info = await store.read(6);
    expect(info.status, 'success');
    expect(info.lastSuccessAt, syncedAt);
    expect(await store.lastSuccessAt(25), isNull);
  });

  test('un fallo remoto queda registrado sin borrar la ultima sync', () async {
    final store = DetailSyncStore(db);
    final syncedAt = DateTime(2026, 12, 3, 12);
    final repository = PokemonDetailLocalRepository(
      db: db,
      remote: remote,
      now: () => syncedAt,
    );

    await repository.refreshDetail(6);
    remote.offline = true;

    await expectLater(
      repository.refreshDetail(6),
      throwsA(isA<NetworkFailure>()),
    );

    final info = await store.read(6);
    expect(info.status, 'failed');
    expect(info.lastErrorCode, 'network');
    expect(info.lastSuccessAt, syncedAt);
  });
}
