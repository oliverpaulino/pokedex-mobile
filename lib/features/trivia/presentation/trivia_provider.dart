
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../data/trivia_local_repository.dart';
import '../data/trivia_historial_repository.dart';
import '../domain/trivia.dart';
import '../domain/trivia_historial.dart';

final triviaRepositoryProvider = Provider<TriviaRepository>((ref) {
  return TriviaLocalRepository(
    ref.watch(appDatabaseProvider),
  );
});

final triviaHistorialRepositoryProvider =
Provider<TriviaHistorialRepository>((ref) {
  return TriviaHistorialLocalRepository(
    ref.watch(appDatabaseProvider),
  );
});

final triviaResultadosProvider =
StreamProvider.autoDispose<List<ResultadoTrivia>>((ref) {
  return ref
      .watch(triviaHistorialRepositoryProvider)
      .observarResultados();
});
