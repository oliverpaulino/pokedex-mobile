
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../../pokemon/data/sync/connection_checker.dart';
import '../domain/trivia.dart';
import 'trivia_provider.dart';

class TriviaPantalla extends ConsumerStatefulWidget {
  const TriviaPantalla({super.key});

  @override
  ConsumerState<TriviaPantalla> createState() =>
      _TriviaPantallaState();
}

class _TriviaPantallaState extends ConsumerState<TriviaPantalla> {
  final TextEditingController _respuestaController =
  TextEditingController();

  final Stopwatch _reloj = Stopwatch();

  Timer? _timer;
  PartidaTrivia? _partida;

  bool _cargando = false;
  String? _mensaje;

  int _segundos = PartidaTrivia.segundosPorPregunta;

  Future<void> _prepararPartida() async {
    if (_cargando) return;

    _timer?.cancel();
    _reloj.stop();
    _respuestaController.clear();

    setState(() {
      _cargando = true;
      _mensaje = null;
      _partida = null;
    });

    try {
      final conexion = ref.read(connectionStatusProvider);

      final preguntas = await ref
          .read(triviaRepositoryProvider)
          .preparar(
        permitirDescarga:
        conexion != ConnectionStatus.offline,
      );

      if (!mounted) return;

      if (preguntas.length < PartidaTrivia.cantidadPreguntas) {
        setState(() {
          _cargando = false;
          _mensaje =
          'Se necesitan al menos 5 Pokémon con imágenes disponibles. '
              'Consulta más Pokémon o inténtalo con conexión.';
        });

        return;
      }

      setState(() {
        _partida = PartidaTrivia(preguntas);
        _cargando = false;
        _segundos = PartidaTrivia.segundosPorPregunta;
      });

      _iniciarTemporizador();
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _cargando = false;
        _mensaje = 'No se pudo preparar la partida.';
      });
    }
  }

  void _iniciarTemporizador() {
    _timer?.cancel();

    _reloj
      ..reset()
      ..start();

    _timer = Timer.periodic(
      const Duration(milliseconds: 200),
          (_) => _actualizarTiempo(),
    );
  }

  int get _tiempoRestante {
    final restante = PartidaTrivia.segundosPorPregunta -
        _reloj.elapsed.inSeconds;

    return restante < 0 ? 0 : restante;
  }

  void _actualizarTiempo() {
    if (!mounted) return;

    final restantes = _tiempoRestante;

    if (restantes == 0) {
      _registrarRespuesta(null);
      return;
    }

    if (restantes != _segundos) {
      setState(() {
        _segundos = restantes;
      });
    }
  }

  void _responder() {
    if (_tiempoRestante == 0) {
      _registrarRespuesta(null);
      return;
    }

    _registrarRespuesta(_respuestaController.text);
  }

  void _registrarRespuesta(String? texto) {
    final partida = _partida;

    if (partida == null || !partida.responder(texto)) {
      return;
    }

    _timer?.cancel();
    _reloj.stop();

    FocusScope.of(context).unfocus();

    setState(() {
      _segundos = _tiempoRestante;
    });
  }

  void _siguientePregunta() {
    final partida = _partida;

    if (partida == null || !partida.respondida) return;

    _respuestaController.clear();

    setState(() {
      partida.avanzar();
      _segundos = PartidaTrivia.segundosPorPregunta;
    });

    if (!partida.terminada) {
      _iniciarTemporizador();
    }
  }

  Widget _mostrarInicio() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.quiz_outlined,
              size: 72,
              color: Colors.indigo,
            ),
            const SizedBox(height: 20),
            const Text(
              '¿Quién es este Pokémon?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Identifica 5 Pokémon por su silueta. '
                  'Tienes 15 segundos por pregunta.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Cada respuesta correcta vale 100 puntos.',
              textAlign: TextAlign.center,
            ),
            if (_mensaje != null) ...[
              const SizedBox(height: 20),
              Text(
                _mensaje!,
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _prepararPartida,
              child: Text(
                _mensaje == null ? 'Comenzar' : 'Reintentar',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mostrarCarga() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Preparando preguntas...'),
        ],
      ),
    );
  }

  Widget _mostrarPregunta(PartidaTrivia partida) {
    final pregunta = partida.preguntaActual;
    final respuesta = partida.respuestaActual;
    final respondida = partida.respondida;

    final String resultado;

    if (respuesta == null) {
      resultado = '';
    } else if (respuesta.tiempoAgotado) {
      resultado = '¡Tiempo agotado!';
    } else if (respuesta.correcta) {
      resultado = '¡Respuesta correcta! +100 puntos';
    } else {
      resultado = 'Respuesta incorrecta';
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pregunta ${partida.numeroPregunta}/'
                  '${PartidaTrivia.cantidadPreguntas}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${partida.puntuacion} pts',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.timer_outlined),
            const SizedBox(width: 8),
            Text('$_segundos segundos'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: _segundos /
              PartidaTrivia.segundosPorPregunta,
          color: _segundos <= 5
              ? Colors.red
              : Colors.indigo,
        ),
        const SizedBox(height: 24),
        const Text(
          '¿Quién es este Pokémon?',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Container(
            height: 240,
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Image.memory(
              pregunta.imagen,
              key: ValueKey(pregunta.pokemonId),
              fit: BoxFit.contain,
              cacheWidth: 256,
              color: respondida ? null : Colors.black,
              colorBlendMode: BlendMode.srcIn,
              semanticLabel: respondida
                  ? pregunta.nombre
                  : 'Silueta del Pokémon',
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Text('Imagen no disponible'),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 24),
        if (!respondida) ...[
          TextField(
            controller: _respuestaController,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(
              labelText: 'Nombre del Pokémon',
              border: OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _responder(),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _respuestaController.text.trim().isEmpty
                ? null
                : _responder,
            child: const Text('Responder'),
          ),
        ] else ...[
          Text(
            resultado,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: respuesta!.correcta
                  ? Colors.green
                  : Colors.red,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'El Pokémon es ${pregunta.nombre}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _siguientePregunta,
            child: Text(
              partida.numeroPregunta ==
                  PartidaTrivia.cantidadPreguntas
                  ? 'Ver resultado'
                  : 'Siguiente pregunta',
            ),
          ),
        ],
      ],
    );
  }

  Widget _mostrarResultado(PartidaTrivia partida) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.emoji_events_outlined,
              size: 80,
              color: Colors.amber,
            ),
            const SizedBox(height: 20),
            const Text(
              'Partida completada',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              '${partida.puntuacion} puntos',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${partida.aciertos} de '
                  '${PartidaTrivia.cantidadPreguntas} respuestas correctas',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _prepararPartida,
              child: const Text('Volver a jugar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contenido() {
    if (_cargando) return _mostrarCarga();

    final partida = _partida;

    if (partida == null) return _mostrarInicio();

    if (partida.terminada) {
      return _mostrarResultado(partida);
    }

    return _mostrarPregunta(partida);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _reloj.stop();
    _respuestaController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trivia'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: IndicadorConectividad(),
          ),
        ),
      ),
      body: SafeArea(
        child: _contenido(),
      ),
    );
  }
}
