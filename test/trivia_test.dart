
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/features/trivia/domain/trivia.dart';

PartidaTrivia crearPartida() {
  final nombres = [
    'pikachu',
    'charmander',
    'bulbasaur',
    'squirtle',
    'mr-mime',
  ];

  return PartidaTrivia(
    List.generate(
      nombres.length,
          (indice) => PreguntaTrivia(
        pokemonId: indice + 1,
        nombre: nombres[indice],
        imagen: Uint8List(0),
      ),
    ),
  );
}

void main() {
  test('Una respuesta correcta suma 100 puntos', () {
    final partida = crearPartida();

    expect(partida.responder('Pikachu'), isTrue);
    expect(partida.puntuacion, 100);
    expect(partida.aciertos, 1);
    expect(partida.respondida, isTrue);
  });

  test('Ignora mayusculas y espacios exteriores', () {
    final partida = crearPartida();

    partida.responder('  PIKACHU  ');

    expect(partida.respuestaActual?.correcta, isTrue);
  });

  test('Una respuesta incorrecta no suma puntos', () {
    final partida = crearPartida();

    partida.responder('Charizard');

    expect(partida.puntuacion, 0);
    expect(partida.aciertos, 0);
    expect(partida.respuestaActual?.correcta, isFalse);
  });

  test('No permite responder dos veces', () {
    final partida = crearPartida();

    expect(partida.responder('pikachu'), isTrue);
    expect(partida.responder('pikachu'), isFalse);
    expect(partida.puntuacion, 100);
    expect(partida.respuestas.length, 1);
  });

  test('Una respuesta vacia no consume la pregunta', () {
    final partida = crearPartida();

    expect(partida.responder('   '), isFalse);
    expect(partida.respondida, isFalse);
  });

  test('El tiempo agotado no suma puntos', () {
    final partida = crearPartida();

    partida.responder(null);

    expect(partida.respuestaActual?.tiempoAgotado, isTrue);
    expect(partida.puntuacion, 0);
    expect(partida.respondida, isTrue);
  });

  test('No avanza antes de responder', () {
    final partida = crearPartida();

    partida.avanzar();

    expect(partida.numeroPregunta, 1);
  });

  test('Avanza correctamente a la siguiente pregunta', () {
    final partida = crearPartida();

    partida.responder('pikachu');
    partida.avanzar();

    expect(partida.numeroPregunta, 2);
    expect(partida.preguntaActual.nombre, 'charmander');
    expect(partida.respondida, isFalse);
  });

  test('Una partida perfecta obtiene 500 puntos', () {
    final partida = crearPartida();

    for (final pregunta in partida.preguntas) {
      partida.responder(pregunta.nombre);
      partida.avanzar();
    }

    expect(partida.terminada, isTrue);
    expect(partida.aciertos, 5);
    expect(partida.puntuacion, 500);
    expect(partida.respuestas.length, 5);
  });

  test('Acepta espacios en nombres separados por guiones', () {
    final partida = crearPartida();

    for (var i = 0; i < 4; i++) {
      partida.responder(null);
      partida.avanzar();
    }

    partida.responder('Mr Mime');

    expect(partida.respuestaActual?.correcta, isTrue);
  });

  test('No permite preguntas con Pokemon repetidos', () {
    final pregunta = PreguntaTrivia(
      pokemonId: 25,
      nombre: 'pikachu',
      imagen: Uint8List(0),
    );

    expect(
          () => PartidaTrivia(List.filled(5, pregunta)),
      throwsArgumentError,
    );
  });
}
