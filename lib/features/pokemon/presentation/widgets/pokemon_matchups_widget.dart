
import 'package:flutter/material.dart';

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
        const Text(
          'Debilidades y resistencias',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        if (multiplicadores.isEmpty)
          const Text('Información no disponible')
        else ...[
          _grupo('Debilidad x4', 4),
          _grupo('Debilidad x2', 2),
          _grupo('Resistencia x0.5', 0.5),
          _grupo('Resistencia x0.25', 0.25),
          _grupo('Inmunidad x0', 0),
        ],
      ],
    );
  }
}
