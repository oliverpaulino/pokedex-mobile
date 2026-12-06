
import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/trivia.dart';
import '../domain/trivia_historial.dart';

class TriviaHistorialLocalRepository
    implements TriviaHistorialRepository {
  final AppDatabase db;

  const TriviaHistorialLocalRepository(this.db);

  @override
  Future<void> guardar(PartidaTrivia partida) async {
    final respuestas = partida.respuestas;

    if (respuestas.length != PartidaTrivia.cantidadPreguntas) {
      throw StateError('La partida no está completa');
    }

    await db.transaction(() async {
      final partidaId = await db.into(db.triviaResults).insert(
        TriviaResultsCompanion.insert(
          score: partida.puntuacion,
          correctAnswers: partida.aciertos,
        ),
      );

      for (final respuesta in respuestas) {
        await db.into(db.triviaAnswers).insert(
          TriviaAnswersCompanion.insert(
            triviaResultId: partidaId,
            pokemonId: respuesta.pokemonId,
            correct: respuesta.correcta,
          ),
        );
      }
    });
  }

  @override
  Stream<List<ResultadoTrivia>> observarResultados() {
    final consulta = db.select(db.triviaResults)
      ..orderBy([
            (tabla) => OrderingTerm.desc(tabla.score),
            (tabla) => OrderingTerm.desc(tabla.playedAt),
            (tabla) => OrderingTerm.desc(tabla.id),
      ]);

    return consulta.watch().map(
          (filas) => filas
          .map(
            (fila) => ResultadoTrivia(
          id: fila.id,
          puntuacion: fila.score,
          aciertos: fila.correctAnswers,
          fecha: fila.playedAt,
        ),
      )
          .toList(growable: false),
    );
  }
}
