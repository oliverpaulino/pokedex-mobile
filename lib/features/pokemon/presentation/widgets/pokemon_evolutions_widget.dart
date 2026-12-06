import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:pokedex/core/localization/idioma.dart';

import '../../domain/pokemon_detail.dart';

class PokemonEvolutionsWidget extends StatelessWidget {
  final List<PokemonEvolution> evolutions;

  const PokemonEvolutionsWidget({
    super.key,
    required this.evolutions,
  });

  String _artworkUrl(int speciesId) {
    return 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$speciesId.png';
  }

  // Traducir el método principal de evolución.
  String _traducirTrigger(BuildContext context, String trigger) {
    return switch (trigger) {
      'level-up' => context.tr('Subir de nivel', 'Level up'),
      'trade' => context.tr('Intercambio', 'Trade'),
      'use-item' => context.tr('Usar objeto', 'Use item'),
      'shed' => context.tr('Evolución especial', 'Special evolution'),
      'unknown' => context.tr('Condición desconocida', 'Unknown condition'),
      _ => trigger.replaceAll('-', ' '),
    };
  }

  // Icono representativo según el método de evolución.
  IconData _iconoTrigger(String trigger) {
    return switch (trigger) {
      'level-up' => Icons.trending_up_rounded,
      'trade' => Icons.swap_horiz_rounded,
      'use-item' => Icons.auto_awesome_rounded,
      'shed' => Icons.stars_rounded,
      _ => Icons.help_outline_rounded,
    };
  }

  String _formatearNombre(String nombre) {
    final limpio = nombre.replaceAll('-', ' ').trim();
    if (limpio.isEmpty) return nombre;
    return limpio[0].toUpperCase() + limpio.substring(1);
  }

  Widget _imagenPokemon(BuildContext context, int id) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 68,
      height: 68,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
      ),
      child: CachedNetworkImage(
        imageUrl: _artworkUrl(id),
        fit: BoxFit.contain,
        placeholder: (context, url) => Icon(
          Icons.catching_pokemon,
          color: colors.onPrimaryContainer.withValues(alpha: 0.5),
          size: 32,
        ),
        errorWidget: (context, url, error) => Icon(
          Icons.catching_pokemon,
          color: colors.onPrimaryContainer,
          size: 32,
        ),
      ),
    );
  }

  Widget _tarjetaPokemon(BuildContext context, int id, String nombre) {
    final colors = Theme.of(context).colorScheme;
    final numero = '#${id.toString().padLeft(4, '0')}';

    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _imagenPokemon(context, id),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    numero,
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatearNombre(nombre),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badgeCondicion(BuildContext context, PokemonEvolution evolucion) {
    final colors = Theme.of(context).colorScheme;
    final tieneDetalle = evolucion.triggerDetail != null &&
        evolucion.triggerDetail!.trim().isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.secondaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _iconoTrigger(evolucion.trigger),
            size: 18,
            color: colors.onSecondaryContainer,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _traducirTrigger(context, evolucion.trigger),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: colors.onSecondaryContainer,
                  ),
                ),
                if (tieneDetalle)
                  Text(
                    evolucion.triggerDetail!.trim(),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Mostrar un Pokémon y sus posibles evoluciones.
  Widget _construirRama(BuildContext context, int id, String nombre) {
    final colors = Theme.of(context).colorScheme;
    final siguientes = evolutions.where(
          (evolucion) => evolucion.fromSpeciesId == id,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _tarjetaPokemon(context, id, nombre),

        // Construir todas las ramas de este Pokémon.
        ...siguientes.map((evolucion) {
          return Container(
            margin: const EdgeInsets.only(left: 24, top: 4),
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: colors.primary.withValues(alpha: 0.35),
                  width: 2,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _badgeCondicion(context, evolucion),
                _construirRama(
                  context,
                  evolucion.toSpeciesId,
                  evolucion.toSpeciesName ?? 'Pokémon ${evolucion.toSpeciesId}',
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
    final colors = Theme.of(context).colorScheme;

    // Identificar los Pokémon que tienen una evolución previa.
    final destinos =
    evolutions.map((evolucion) => evolucion.toSpeciesId).toSet();

    // Encontrar los Pokémon iniciales de la cadena.
    final origenes = <int, String>{};

    for (final evolucion in evolutions) {
      if (!destinos.contains(evolucion.fromSpeciesId)) {
        origenes[evolucion.fromSpeciesId] =
            evolucion.fromSpeciesName ?? 'Pokémon ${evolucion.fromSpeciesId}';
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.account_tree_rounded,
              color: colors.primary,
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              context.tr('Evoluciones', 'Evolutions'),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (evolutions.isEmpty)
          Card(
            elevation: 0,
            color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    context.tr('No evoluciona', 'Does not evolve'),
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          )
        else
          ...origenes.entries.map(
                (origen) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _construirRama(
                context,
                origen.key,
                origen.value,
              ),
            ),
          ),
      ],
    );
  }
}