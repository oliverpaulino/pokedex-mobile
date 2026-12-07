
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/localization/idioma.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../../pokemon/data/sync/connection_checker.dart';
import '../domain/trivia.dart';
import 'trivia_historial_pantalla.dart';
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
  bool _errorPreparacion = false;
  int? _cantidadDisponible;

  bool _guardando = false;
  bool _guardada = false;
  bool _errorGuardado = false;

  int _segundos = PartidaTrivia.segundosPorPregunta;

  Future<void> _prepararPartida() async {
    if (_cargando || _guardando) return;

    _timer?.cancel();
    _reloj.stop();
    _respuestaController.clear();

    setState(() {
      _cargando = true;
      _errorPreparacion = false;
      _cantidadDisponible = null;
      _partida = null;
      _guardada = false;
      _errorGuardado = false;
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
          _cantidadDisponible = preguntas.length;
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
        _errorPreparacion = true;
      });
    }
  }

  Future<void> _guardarPartida() async {
    final partida = _partida;

    if (partida == null ||
        _guardando ||
        _guardada ||
        partida.respuestas.length != PartidaTrivia.cantidadPreguntas) {
      return;
    }

    setState(() {
      _guardando = true;
      _errorGuardado = false;
    });

    try {
      await ref
          .read(triviaHistorialRepositoryProvider)
          .guardar(partida);

      if (!mounted) return;

      setState(() {
        _guardada = true;
        _guardando = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _guardando = false;
        _errorGuardado = true;
      });
    }
  }

  void _abrirHistorial() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const TriviaHistorialPantalla(),
      ),
    );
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

    if (partida.respuestas.length ==
        PartidaTrivia.cantidadPreguntas) {
      unawaited(_guardarPartida());
    }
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

  String? _mensajeInicio() {
    final disponibles = _cantidadDisponible;
    final minimo = PartidaTrivia.cantidadPreguntas;

    if (disponibles != null) {
      return context.tr(
        'Datos insuficientes.\n'
            'Hay $disponibles de $minimo Pokémon con imágenes disponibles.\n'
            'Conéctate a Internet y consulta más Pokémon antes de reintentar.',
        'Insufficient data.\n'
            '$disponibles of $minimo Pokémon with available images were found.\n'
            'Connect to the Internet and browse more Pokémon before retrying.',
      );
    }

    if (_errorPreparacion) {
      return context.tr(
        'No se pudo preparar la partida.',
        'Unable to prepare the game.',
      );
    }

    return null;
  }

  Widget _mostrarInicio() {
    final colores = Theme.of(context).colorScheme;
    final mensaje = _mensajeInicio();

    const cantidad = PartidaTrivia.cantidadPreguntas;
    const segundos = PartidaTrivia.segundosPorPregunta;
    const puntos = PartidaTrivia.puntosPorAcierto;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.quiz_outlined,
              size: 72,
              color: colores.primary,
            ),
            const SizedBox(height: 20),
            Text(
              context.tr(
                '¿Quién es este Pokémon?',
                "Who's that Pokémon?",
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.tr(
                'Identifica $cantidad Pokémon por su silueta. '
                    'Tienes $segundos segundos por pregunta.',
                'Identify $cantidad Pokémon by their silhouettes. '
                    'You have $segundos seconds per question.',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(
                'Cada respuesta correcta vale $puntos puntos.',
                'Each correct answer is worth $puntos points.',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(
                'Puedes jugar sin Internet si tienes al menos '
                    '$cantidad Pokémon con imágenes guardadas.',
                'You can play offline if you have at least '
                    '$cantidad Pokémon with saved images.',
              ),
              textAlign: TextAlign.center,
            ),
            if (mensaje != null) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 28,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        mensaje,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _prepararPartida,
              child: Text(
                mensaje == null
                    ? context.tr('Comenzar', 'Start')
                    : context.tr('Reintentar', 'Retry'),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _abrirHistorial,
              icon: const Icon(Icons.leaderboard_outlined),
              label: Text(
                context.tr(
                  'Ranking y logros',
                  'Ranking and achievements',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mostrarCarga() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(
            context.tr(
              'Preparando preguntas...',
              'Preparing questions...',
            ),
          ),
        ],
      ),
    );
  }

  Widget _mostrarPregunta(PartidaTrivia partida) {
    final colores = Theme.of(context).colorScheme;
    final colorExito = colores.brightness == Brightness.dark
        ? Colors.green.shade300
        : Colors.green.shade800;
    final pregunta = partida.preguntaActual;
    final respuesta = partida.respuestaActual;
    final respondida = partida.respondida;

    const puntos = PartidaTrivia.puntosPorAcierto;

    final String resultado;

    if (respuesta == null) {
      resultado = '';
    } else if (respuesta.tiempoAgotado) {
      resultado = context.tr(
        '¡Tiempo agotado!',
        "Time's up!",
      );
    } else if (respuesta.correcta) {
      resultado = context.tr(
        '¡Respuesta correcta! +$puntos puntos',
        'Correct answer! +$puntos points',
      );
    } else {
      resultado = context.tr(
        'Respuesta incorrecta',
        'Incorrect answer',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${context.tr('Pregunta', 'Question')} '
                  '${partida.numeroPregunta}/'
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
            Text(
              context.tr(
                '$_segundos segundos',
                '$_segundos seconds',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: _segundos / PartidaTrivia.segundosPorPregunta,
          color: _segundos <= 5
              ? colores.error
              : colores.primary,
        ),
        const SizedBox(height: 24),
        Text(
          context.tr(
            '¿Quién es este Pokémon?',
            "Who's that Pokémon?",
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(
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
              color: respondida ? null : colores.onSurface,
              colorBlendMode: BlendMode.srcIn,
              semanticLabel: respondida
                  ? pregunta.nombre
                  : context.tr(
                'Silueta del Pokémon',
                'Pokémon silhouette',
              ),
              errorBuilder: (context, error, stackTrace) {
                return Center(
                  child: Text(
                    context.tr(
                      'Imagen no disponible',
                      'Image unavailable',
                    ),
                  ),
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
            decoration: InputDecoration(
              labelText: context.tr(
                'Nombre del Pokémon',
                'Pokémon name',
              ),
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _responder(),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _respuestaController.text.trim().isEmpty
                ? null
                : _responder,
            child: Text(
              context.tr('Responder', 'Submit answer'),
            ),
          ),
        ] else ...[
          Text(
            resultado,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: respuesta!.correcta
                  ? colorExito
                  : colores.error,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.tr(
              'El Pokémon es ${pregunta.nombre}',
              'The Pokémon is ${pregunta.nombre}',
            ),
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
                  ? context.tr(
                'Ver resultado',
                'View result',
              )
                  : context.tr(
                'Siguiente pregunta',
                'Next question',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _mostrarResultado(PartidaTrivia partida) {
    final colores = Theme.of(context).colorScheme;
    final oscuro = colores.brightness == Brightness.dark;
    final colorExito = oscuro ? Colors.green.shade300 : Colors.green.shade800;
    final colorTrofeo = oscuro ? Colors.amber.shade300 : Colors.amber.shade900;
    const cantidad = PartidaTrivia.cantidadPreguntas;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.emoji_events_outlined,
              size: 80,
              color: colorTrofeo,
            ),
            const SizedBox(height: 20),
            Text(
              context.tr(
                'Partida completada',
                'Game completed',
              ),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              context.tr(
                '${partida.puntuacion} puntos',
                '${partida.puntuacion} points',
              ),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: colores.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.tr(
                '${partida.aciertos} de $cantidad respuestas correctas',
                '${partida.aciertos} of $cantidad correct answers',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (_guardando) ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 12),
              Text(
                context.tr(
                  'Guardando partida...',
                  'Saving game...',
                ),
              ),
            ],
            if (_guardada)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle,
                    color: colorExito,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.tr(
                      'Partida guardada',
                      'Game saved',
                    ),
                  ),
                ],
              ),
            if (_errorGuardado) ...[
              Text(
                context.tr(
                  'No se pudo guardar la partida.',
                  'Unable to save the game.',
                ),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colores.error,
                ),
              ),
              TextButton(
                onPressed: _guardarPartida,
                child: Text(
                  context.tr(
                    'Reintentar guardado',
                    'Retry saving',
                  ),
                ),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _guardada
                  ? _prepararPartida
                  : null,
              child: Text(
                context.tr(
                  'Volver a jugar',
                  'Play again',
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _guardada
                  ? _abrirHistorial
                  : null,
              icon: const Icon(Icons.leaderboard_outlined),
              label: Text(
                context.tr(
                  'Ranking y logros',
                  'Ranking and achievements',
                ),
              ),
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
        actions: [
          IconButton(
            tooltip: context.tr(
              'Ranking y logros',
              'Ranking and achievements',
            ),
            icon: const Icon(Icons.leaderboard_outlined),
            onPressed: !_cargando &&
                (_partida == null ||
                    (_partida!.terminada && _guardada))
                ? _abrirHistorial
                : null,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            MediaQuery.textScalerOf(context).scale(76),
          ),
          child: const Padding(
            padding: EdgeInsets.all(12),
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
