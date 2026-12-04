import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../domain/pokemon_detail.dart';

/// La pantalla de detalle observa este Stream: siempre sale de Drift y nunca
/// espera a la red. Al abrir un detalle se comprueba su vigencia y, solo si
/// hace falta, se lanza una actualizacion por id en segundo plano.
final pokemonDetailProvider =
    StreamProvider.autoDispose.family<PokemonDetail?, int>((ref, id) {
  final repository = ref.watch(pokemonDetailRepositoryProvider);

  unawaited(
    repository.refreshDetailIfStale(id).then<void>(
          (_) {},
          onError: (Object error, StackTrace stackTrace) {
            // La UI sigue mostrando lo que haya en Drift.
            debugPrint('No se pudo actualizar el detalle $id: $error');
          },
        ),
  );

  return repository.watchDetail(id);
});

/// Ultima sincronizacion por recurso de detalle; permite mostrar frescura sin
/// bloquear la lectura local.
final pokemonDetailLastSyncProvider =
    StreamProvider.autoDispose.family<DateTime?, int>((ref, id) {
  return ref.watch(pokemonDetailRepositoryProvider).watchLastSync(id);
});
