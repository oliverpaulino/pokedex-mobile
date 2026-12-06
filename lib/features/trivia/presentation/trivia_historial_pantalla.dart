
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/idioma.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../domain/trivia_historial.dart';
import 'trivia_provider.dart';

class TriviaHistorialPantalla extends ConsumerWidget {
  const TriviaHistorialPantalla({super.key});

  Widget _estadistica(String titulo, int valor) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                '$valor',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 4),
              Text(titulo),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mostrarLogro(
      BuildContext context,
      LogroTrivia logro,
      ResumenTrivia resumen,
      ) {
    final desbloqueado = logro.desbloqueado(resumen);

    final (titulo, descripcion, icono) = switch (logro) {
      LogroTrivia.primerPaso => (
      context.tr('Primer paso', 'First step'),
      context.tr(
        'Completar una partida',
        'Complete one game',
      ),
      Icons.military_tech,
      ),
      LogroTrivia.partidaPerfecta => (
      context.tr(
        'Partida perfecta',
        'Perfect game',
      ),
      context.tr(
        'Obtener 500 puntos',
        'Score 500 points',
      ),
      Icons.emoji_events,
      ),
      LogroTrivia.experto => (
      context.tr(
        'Experto Pokémon',
        'Pokémon expert',
      ),
      context.tr(
        'Acumular 20 respuestas correctas',
        'Accumulate 20 correct answers',
      ),
      Icons.stars,
      ),
      LogroTrivia.veterano => (
      context.tr(
        'Entrenador veterano',
        'Veteran trainer',
      ),
      context.tr(
        'Completar 10 partidas',
        'Complete 10 games',
      ),
      Icons.workspace_premium,
      ),
    };

    final estado = desbloqueado
        ? context.tr('Desbloqueado', 'Unlocked')
        : context.tr('Bloqueado', 'Locked');

    return Card(
      child: ListTile(
        leading: Icon(
          icono,
          size: 36,
          color: desbloqueado
              ? Colors.amber
              : Colors.grey,
        ),
        title: Text(titulo),
        subtitle: Text(
          '$descripcion\n$estado',
        ),
        trailing: Icon(
          desbloqueado
              ? Icons.check_circle
              : Icons.lock_outline,
          color: desbloqueado
              ? Colors.green
              : Colors.grey,
        ),
      ),
    );
  }

  Widget _mostrarResultado(
      BuildContext context,
      ResultadoTrivia resultado,
      int posicion,
      ) {
    final fecha = MaterialLocalizations.of(context)
        .formatShortDate(resultado.fecha.toLocal());

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text('$posicion'),
        ),
        title: Text(
          context.tr(
            '${resultado.puntuacion} puntos',
            '${resultado.puntuacion} points',
          ),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          context.tr(
            '${resultado.aciertos} aciertos · $fecha',
            '${resultado.aciertos} correct answers · $fecha',
          ),
        ),
        trailing: posicion == 1
            ? const Icon(
          Icons.emoji_events,
          color: Colors.amber,
        )
            : null,
      ),
    );
  }

  Widget _mostrarHistorial(
      BuildContext context,
      List<ResultadoTrivia> resultados,
      ) {
    final resumen = ResumenTrivia(resultados);
    final ranking = resultados.take(10).toList();

    final logrosDesbloqueados = LogroTrivia.values
        .where((logro) => logro.desbloqueado(resumen))
        .length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            _estadistica(
              context.tr('Partidas', 'Games'),
              resumen.partidas,
            ),
            _estadistica(
              context.tr('Récord', 'High score'),
              resumen.mejorPuntuacion,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(
            'Aciertos acumulados: ${resumen.aciertos}',
            'Total correct answers: ${resumen.aciertos}',
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              context.tr('Logros', 'Achievements'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$logrosDesbloqueados/${LogroTrivia.values.length}',
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final logro in LogroTrivia.values)
          _mostrarLogro(
            context,
            logro,
            resumen,
          ),
        const SizedBox(height: 24),
        Text(
          context.tr(
            'Mejores partidas',
            'Top games',
          ),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        if (ranking.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              context.tr(
                'Todavía no hay partidas registradas. '
                    'Completa una partida para aparecer en el ranking.',
                'No games have been recorded yet. '
                    'Complete a game to appear in the ranking.',
              ),
              textAlign: TextAlign.center,
            ),
          ),
        for (var i = 0; i < ranking.length; i++)
          _mostrarResultado(
            context,
            ranking[i],
            i + 1,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultados = ref.watch(triviaResultadosProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr(
            'Ranking y logros',
            'Ranking and achievements',
          ),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: const [
          SelectorIdioma(),
        ],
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
        child: resultados.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stackTrace) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.tr(
                    'No se pudo cargar el historial',
                    'Unable to load game history',
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () {
                    ref.invalidate(triviaResultadosProvider);
                  },
                  child: Text(
                    context.tr('Reintentar', 'Retry'),
                  ),
                ),
              ],
            ),
          ),
          data: (datos) => _mostrarHistorial(
            context,
            datos,
          ),
        ),
      ),
    );
  }
}
