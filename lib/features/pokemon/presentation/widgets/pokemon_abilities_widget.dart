import 'package:flutter/material.dart';
import 'package:pokedex/core/localization/idioma.dart';

import '../../domain/pokemon_detail.dart';

class PokemonAbilitiesWidget extends StatelessWidget {
  final List<PokemonAbility> abilities;

  const PokemonAbilitiesWidget({
    super.key,
    required this.abilities,
  });

  String _resumirEfecto(BuildContext context, String? efecto) {
    if (efecto == null || efecto.trim().isEmpty) {
      return context.tr(
        'Descripción no disponible',
        'Description not available',
      );
    }

    final texto = efecto.trim();

    if (texto.length <= 160) {
      return texto;
    }

    return '${texto.substring(0, 157)}...';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('Habilidades', 'Abilities'),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        if (abilities.isEmpty)
          Text(
            context.tr(
              'Habilidades no disponibles',
              'Abilities not available',
            ),
          ),
        ...abilities.map((habilidad) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        habilidad.name.replaceAll('-', ' '),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (habilidad.isHidden)
                        Chip(
                          label: Text(context.tr('Oculta', 'Hidden')),
                          avatar: const Icon(
                            Icons.visibility_off,
                            size: 18,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _resumirEfecto(context, habilidad.effectSummary),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}