import 'package:flutter/material.dart';
import 'package:pokedex/core/localization/idioma.dart';

import '../../domain/pokemon_detail.dart';

class PokemonStatsWidget extends StatelessWidget {
  final PokemonDetailStats stats;

  const PokemonStatsWidget({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('Estadísticas base', 'Base Stats'),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        _barra(context, 'HP', stats.hp, Colors.green),
        _barra(context, context.tr('Ataque', 'Attack'), stats.attack, Colors.orange),
        _barra(context, context.tr('Defensa', 'Defense'), stats.defense, Colors.amber),
        _barra(
          context,
          context.tr('At. especial', 'Sp. Atk'),
          stats.specialAttack,
          Colors.blue,
        ),
        _barra(
          context,
          context.tr('Def. especial', 'Sp. Def'),
          stats.specialDefense,
          Colors.teal,
        ),
        _barra(context, context.tr('Velocidad', 'Speed'), stats.speed, Colors.pink),
        const Divider(),
        Text(
          'Total: ${stats.total}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _barra(BuildContext context, String nombre, int valor, MaterialColor paleta) {
    final oscuro = Theme.of(context).brightness == Brightness.dark;
    final color = oscuro ? paleta.shade300 : paleta.shade900;
    final progreso = (valor / 255).clamp(0.0, 1.0);
    final porcentaje = progreso * 100;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(nombre),
              ),
              const SizedBox(width: 8),
              Text(
                '$valor (${porcentaje.toStringAsFixed(1)}%)',
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progreso,
            color: color,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
            semanticsLabel: nombre,
            semanticsValue: '$valor ${context.tr('de', 'of')} 255',
          ),
        ],
      ),
    );
  }
}