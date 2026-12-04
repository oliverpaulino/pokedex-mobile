import 'package:flutter/material.dart';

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
        const Text(
          'Estadísticas base',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        _barra('HP', stats.hp, Colors.green),
        _barra('Ataque', stats.attack, Colors.orange),
        _barra('Defensa', stats.defense, Colors.amber),
        _barra(
          'At. especial',
          stats.specialAttack,
          Colors.blue,
        ),
        _barra(
          'Def. especial',
          stats.specialDefense,
          Colors.teal,
        ),
        _barra('Velocidad', stats.speed, Colors.pink),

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

  Widget _barra(String nombre, int valor, Color color) {
    final progreso = (valor / 255).clamp(0.0, 1.0);
    final porcentaje = progreso * 100;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(nombre),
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
            semanticsValue: '$valor de 255',
          ),
        ],
      ),
    );
  }
}