import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../domain/catalog_load.dart';
import '../../domain/entities.dart';
import '../../domain/failures.dart';
import '../../domain/pokemon_repository.dart';
import '../../domain/sync_policy.dart';
import '../sync/catalog_load_store.dart';
import '../dto/pokemon_catalog_dto.dart';
import '../mappers/pokemon_mapper.dart';
import '../remote/pokemon_remote_data_source.dart';

class CatalogLoader {
  final PokemonCatalogRemoteDataSource remoteDataSource;
  final PokemonRepository repository;
  final CatalogLoadStore store;
  final PokemonMapper mapper;
  final int pageSize;
  final int maxAttempts;
  final Duration initialBackoff;
  final Future<void> Function(Duration) sleep;
  final int Function(int max) randomInt;
  final DateTime Function() now;
  final SyncPolicy policy;

  final void Function()? onRemoteFailure;
  final void Function(int)? onActivityChanged;

  Future<void>? _activeLoad;

  CatalogLoader({
    required this.remoteDataSource,
    required this.repository,
    required this.store,
    this.mapper = const PokemonMapper(),
    this.pageSize = 20,
    this.maxAttempts = 3,
    this.initialBackoff = const Duration(milliseconds: 1000),
    Future<void> Function(Duration)? sleep,
    int Function(int max)? randomInt,
    this.now = DateTime.now,
    this.policy = SyncPolicy.standard,
    this.onRemoteFailure,
    this.onActivityChanged,
  })  : sleep = sleep ?? ((duration) => Future<void>.delayed(duration)),
        randomInt = randomInt ?? Random().nextInt;

  /// Carga si los datos vencieron o la ultima operacion no se completo.
  Future<void> loadIfStale({DateTime? now}) async {
    final info = await store.read();
    final stale = policy.isCatalogStale(
      info.lastSuccessAt,
      now: now ?? this.now(),
    );

    if (!stale && info.status == CatalogLoadStatus.success) {
      return;
    }

    await load();
  }

  /// Fuerza una sincronizacion completa. Es single-flight: si ya hay una
  /// carga en curso, comparte esa misma operacion.
  Future<void> load() {
    final active = _activeLoad;
    if (active != null) {
      return active;
    }

    final future = _run();
    final tracked = future.whenComplete(() {
      _activeLoad = null;
    });
    _activeLoad = tracked;
    return tracked;
  }

  Future<void> _run() async {
    await store.markRunning();

    // Notificar que comenzó una sincronización.
    onActivityChanged?.call(1);

    try {
      final pokemons = <Pokemon>[];
      final ids = <int>{};

      var offset = 0;
      int? expectedTotal;

      while (true) {
        final page = await _fetchPageWithRetry(offset: offset);
        final totalCount = page.totalCount;

        if (totalCount <= 0 ||
            (expectedTotal != null && expectedTotal != totalCount) ||
            page.pokemons.isEmpty ||
            page.pokemons.length > pageSize ||
            offset + page.pokemons.length > totalCount) {
          onRemoteFailure?.call();

          throw const GraphqlFailure(
            'El catalogo remoto esta incompleto o es inconsistente',
          );
        }

        expectedTotal ??= totalCount;

        final entities = mapper.toEntities(page);

        for (final pokemon in entities) {
          if (!ids.add(pokemon.id)) {
            onRemoteFailure?.call();

            throw const GraphqlFailure(
              'La API devolvio Pokemon duplicados',
            );
          }

          pokemons.add(pokemon);
        }

        offset += entities.length;

        debugPrint(
          'Catalogo descargado: $offset/$totalCount',
        );

        if (offset == totalCount) {
          break;
        }
      }

      // Confirmar datos y metadatos juntos.
      await store.db.transaction(() async {
        await repository.savePokemon(pokemons);
        await store.markSuccess(now());
      });

      debugPrint(
        'Sincronizacion completada: ${pokemons.length} Pokemon',
      );
    } on AppFailure catch (failure) {
      debugPrint(
        'Sincronización fallida: ${failure.runtimeType}: ${failure.message}',
      );

      await store.markFailed(
        errorCode: failure.code,
        errorMessage: failure.message,
      );
    } catch (error) {
      debugPrint('Sincronización fallida: $error');

      await store.markFailed(
        errorCode: 'unknown',
        errorMessage: error.toString(),
      );
    } finally {
      // Notificar que terminó, independientemente del resultado.
      onActivityChanged?.call(-1);
    }
  }

  Future<PokemonCatalogDto> _fetchPageWithRetry({
    required int offset,
  }) async {
    var attempt = 0;
    var backoff = initialBackoff;

    while (attempt < maxAttempts) {
      attempt++;

      try {
        return await remoteDataSource.fetchCatalog(
          limit: pageSize,
          offset: offset,
        );
      } on AppFailure catch (failure) {
        // Informar inmediatamente al monitor de un fallo remoto.
        if (_isRetryable(failure) || failure is UnknownFailure) {
          onRemoteFailure?.call();
        }

        final canRetry = _isRetryable(failure) &&
            attempt < maxAttempts;

        if (!canRetry) {
          rethrow;
        }

        final delay = _retryDelay(backoff);

        debugPrint(
          '${failure.runtimeType}: ${failure.message}. '
              'Reintento ${attempt + 1}/$maxAttempts en '
              '${delay.inMilliseconds}ms (backoff + jitter)',
        );

        await store.markWaitingRetry(
          errorCode: failure.code,
          errorMessage: failure.message,
        );

        await sleep(delay);
        await store.markRunning();

        backoff *= 2;
      }
    }

    throw const UnknownFailure();
  }

  /// Jitter del 50–100 %: nunca espera 0 y evita que varias cargas vuelvan
  /// a coincidir exactamente después de la misma interrupción.
  Duration _retryDelay(Duration backoff) {
    final milliseconds = backoff.inMilliseconds;
    final lower = milliseconds ~/ 2;
    final span = milliseconds - lower + 1;

    return Duration(
      milliseconds: lower + randomInt(span),
    );
  }

  bool _isRetryable(AppFailure failure) {
    return failure is NetworkFailure ||
        failure is TimeoutFailure ||
        failure is RateLimitFailure ||
        failure is GraphqlFailure;
  }
}
