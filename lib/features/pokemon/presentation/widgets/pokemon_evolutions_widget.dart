
import 'package:flutter/material.dart';

import '../../domain/pokemon_detail.dart';

class PokemonEvolutionsWidget extends StatelessWidget {
  final List<PokemonEvolution> evolutions;

  const PokemonEvolutionsWidget({
    super.key,
    required this.evolutions,
  });

  // Traducir el metodo principal de evolucion.
  String _traducirTrigger(String trigger) {
    return switch (trigger) {
      'level-up' => 'Subir de nivel',
      'trade' => 'Intercambio',
      'use-item' => 'Usar objeto',
      'shed' => 'Evolución especial',
      'unknown' => 'Condición desconocida',
      _ => trigger.replaceAll('-', ' '),
    };
  }

  // Mostrar un Pokemon y sus posibles evoluciones.
  Widget _construirRama(int id, String nombre) {
    final siguientes = evolutions.where(
          (evolucion) => evolucion.fromSpeciesId == id,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.catching_pokemon),
            title: Text(nombre),
            subtitle: Text(
              '#${id.toString().padLeft(4, '0')}',
            ),
          ),
        ),

        // Construir todas las ramas de este Pokemon.
        ...siguientes.map((evolucion) {
          return Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.subdirectory_arrow_right),

                Text(
                  _traducirTrigger(evolucion.trigger),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                if (evolucion.triggerDetail != null &&
                    evolucion.triggerDetail!.isNotEmpty)
                  Text(evolucion.triggerDetail!),

                _construirRama(
                  evolucion.toSpeciesId,
                  evolucion.toSpeciesName ??
                      'Pokémon ${evolucion.toSpeciesId}',
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Identificar los Pokemon que tienen una evolucion previa.
    final destinos = evolutions
        .map((evolucion) => evolucion.toSpeciesId)
        .toSet();

    // Encontrar los Pokemon iniciales de la cadena.
    final origenes = <int, String>{};

    for (final evolucion in evolutions) {
      if (!destinos.contains(evolucion.fromSpeciesId)) {
        origenes[evolucion.fromSpeciesId] =
            evolucion.fromSpeciesName ??
                'Pokémon ${evolucion.fromSpeciesId}';
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Evoluciones',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        if (evolutions.isEmpty)
          const Text('No evoluciona')
        else
          ...origenes.entries.map(
                (origen) => _construirRama(
              origen.key,
              origen.value,
            ),
          ),
      ],
    );
  }
}
