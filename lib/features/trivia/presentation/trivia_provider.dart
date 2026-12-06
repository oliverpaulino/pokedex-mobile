
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../data/trivia_local_repository.dart';
import '../domain/trivia.dart';

final triviaRepositoryProvider = Provider<TriviaRepository>((ref) {
  return TriviaLocalRepository(
    ref.watch(appDatabaseProvider),
  );
});
