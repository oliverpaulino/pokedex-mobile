
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
      LogroTrivia logro,
      ResumenTrivia resumen,
      ) {
    final desbloqueado = logro.desbloqueado(resumen);

    final (titulo, descripcion, icono) = switch (logro) {
      LogroTrivia.primerPaso => (
      'Primer paso',
      'Completar una partida',
      Icons.military_tech,
      ),
      LogroTrivia.partidaPerfecta => (
      'Partida perfecta',
      'Obtener 500 puntos',
      Icons.emoji_events,
      ),
      LogroTrivia.experto => (
      'Experto Pokémon',
      'Acumular 20 respuestas correctas',
      Icons.stars,
      ),
      LogroTrivia.veterano => (
      'Entrenador veterano',
      'Completar 10 partidas',
      Icons.workspace_premium,
      ),
    };

    return Card(
      child: ListTile(
        leading: Icon(
          icono,
          size: 36,
          color: desbloqueado ? Colors.amber : Colors.grey,
        ),
        title: Text(titulo),
        subtitle: Text(
          '$descripcion\n'
              '${desbloqueado ? 'Desbloqueado' : 'Bloqueado'}',
        ),
        trailing: Icon(
          desbloqueado ? Icons.check_circle : Icons.lock_outline,
          color: desbloqueado ? Colors.green : Colors.grey,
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
          '${resultado.puntuacion} puntos',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${resultado.aciertos} aciertos · $fecha',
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
            _estadistica('Partidas', resumen.partidas),
            _estadistica('Récord', resumen.mejorPuntuacion),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Aciertos acumulados: ${resumen.aciertos}',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Logros',
              style: TextStyle(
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
          _mostrarLogro(logro, resumen),
        const SizedBox(height: 24),
        const Text(
          'Mejores partidas',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        if (ranking.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Todavía no hay partidas registradas. '
                  'Completa una partida para aparecer en el ranking.',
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
        title: const Text('Ranking y logros'),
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
        child: resultados.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stackTrace) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'No se pudo cargar el historial',
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () {
                    ref.invalidate(triviaResultadosProvider);
                  },
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
          data: (datos) => _mostrarHistorial(context, datos),
        ),
      ),
    );
  }
}
