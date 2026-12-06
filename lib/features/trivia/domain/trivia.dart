import 'dart:typed_data';

class PreguntaTrivia {
  final int pokemonId;
  final String nombre;
  final Uint8List imagen;

  const PreguntaTrivia({
    required this.pokemonId,
    required this.nombre,
    required this.imagen,
  });
}

class RespuestaTrivia {
  final int pokemonId;
  final bool correcta;
  final bool tiempoAgotado;

  const RespuestaTrivia({
    required this.pokemonId,
    required this.correcta,
    required this.tiempoAgotado,
  });
}

abstract interface class TriviaRepository {
  Future<List<PreguntaTrivia>> preparar({
    required bool permitirDescarga,
  });
}

class PartidaTrivia {
  static const int cantidadPreguntas = 5;
  static const int segundosPorPregunta = 15;
  static const int puntosPorAcierto = 100;

  final List<PreguntaTrivia> preguntas;
  final List<RespuestaTrivia> _respuestas = [];

  int _indice = 0;
  bool _terminada = false;

  PartidaTrivia(List<PreguntaTrivia> preguntas)
      : preguntas = List.unmodifiable(preguntas) {
    if (preguntas.length != cantidadPreguntas ||
        preguntas.map((p) => p.pokemonId).toSet().length !=
            cantidadPreguntas) {
      throw ArgumentError('Preguntas de trivia inválidas');
    }
  }

  int get numeroPregunta => _indice + 1;

  PreguntaTrivia get preguntaActual => preguntas[_indice];

  bool get terminada => _terminada;

  bool get respondida => _respuestas.length > _indice;

  List<RespuestaTrivia> get respuestas =>
      List.unmodifiable(_respuestas);

  RespuestaTrivia? get respuestaActual =>
      respondida ? _respuestas[_indice] : null;

  int get aciertos =>
      _respuestas.where((respuesta) => respuesta.correcta).length;

  int get puntuacion => aciertos * puntosPorAcierto;

  static int get puntuacionMaxima =>
      cantidadPreguntas * puntosPorAcierto;

  bool responder(String? texto) {
    if (_terminada || respondida) return false;

    if (texto != null && texto.trim().isEmpty) {
      return false;
    }

    final correcta = texto != null &&
        _normalizar(texto) == _normalizar(preguntaActual.nombre);

    _respuestas.add(
      RespuestaTrivia(
        pokemonId: preguntaActual.pokemonId,
        correcta: correcta,
        tiempoAgotado: texto == null,
      ),
    );

    return true;
  }

  void avanzar() {
    if (_terminada || !respondida) return;

    if (_indice == preguntas.length - 1) {
      _terminada = true;
    } else {
      _indice++;
    }
  }

  String _normalizar(String texto) {
    return texto
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'\s+'), '-');
  }
}