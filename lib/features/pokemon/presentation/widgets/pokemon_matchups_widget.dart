import 'package:flutter/material.dart';
import 'package:pokedex/core/localization/idioma.dart';

class PokemonMatchupsWidget extends StatelessWidget {
  final Map<String, double> multiplicadores;

  const PokemonMatchupsWidget({
    super.key,
    required this.multiplicadores,
  });

  Widget _grupo(String titulo, double factor) {
    // Buscar los tipos que tienen este multiplicador.
    final tipos = multiplicadores.entries
        .where((e) => e.value == factor)
        .map((e) => e.key)
        .toList();

    if (tipos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        Wrap(
          spacing: 8,
          children: tipos.map((tipo) {
            return Chip(
              label: Text(tipo),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr(
            'Debilidades y resistencias',
            'Weaknesses and resistances',
          ),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        if (multiplicadores.isEmpty)
          Text(
            context.tr(
              'Información no disponible',
              'Information not available',
            ),
          )
        else ...[
          _grupo(context.tr('Debilidad x4', 'Weakness x4'), 4),
          _grupo(context.tr('Debilidad x2', 'Weakness x2'), 2),
          _grupo(context.tr('Resistencia x0.5', 'Resistance x0.5'), 0.5),
          _grupo(context.tr('Resistencia x0.25', 'Resistance x0.25'), 0.25),
          _grupo(context.tr('Inmunidad x0', 'Immunity x0'), 0),
        ],
      ],
    );
  }
}