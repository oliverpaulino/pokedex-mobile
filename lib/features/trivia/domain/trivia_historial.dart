
import 'trivia.dart';

class ResultadoTrivia {
  final int id;
  final int puntuacion;
  final int aciertos;
  final DateTime fecha;

  const ResultadoTrivia({
    required this.id,
    required this.puntuacion,
    required this.aciertos,
    required this.fecha,
  });
}

class ResumenTrivia {
  final List<ResultadoTrivia> resultados;

  ResumenTrivia(List<ResultadoTrivia> resultados)
      : resultados = List.unmodifiable(resultados);

  int get partidas => resultados.length;

  int get aciertos => resultados.fold(
    0,
        (total, resultado) => total + resultado.aciertos,
  );

  int get mejorPuntuacion => resultados.fold(
    0,
        (mejor, resultado) =>
    resultado.puntuacion > mejor
        ? resultado.puntuacion
        : mejor,
  );
}

enum LogroTrivia {
  primerPaso,
  partidaPerfecta,
  experto,
  veterano;

  bool desbloqueado(ResumenTrivia resumen) {
    return switch (this) {
      LogroTrivia.primerPaso => resumen.partidas >= 1,
      LogroTrivia.partidaPerfecta =>
      resumen.mejorPuntuacion >= PartidaTrivia.puntuacionMaxima,
      LogroTrivia.experto => resumen.aciertos >= 20,
      LogroTrivia.veterano => resumen.partidas >= 10,
    };
  }
}

abstract interface class TriviaHistorialRepository {
  Future<void> guardar(PartidaTrivia partida);

  Stream<List<ResultadoTrivia>> observarResultados();
}
