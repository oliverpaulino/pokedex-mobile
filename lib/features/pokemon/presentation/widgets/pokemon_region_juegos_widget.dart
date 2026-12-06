
import 'package:flutter/material.dart';

import '../../../../core/localization/idioma.dart';
import '../../domain/pokemon_detail.dart';

class PokemonRegionJuegosWidget extends StatelessWidget {
  final PokemonDetail pokemon;

  const PokemonRegionJuegosWidget({
    super.key,
    required this.pokemon,
  });

  // Obtener la región principal según la generación.
  String _obtenerRegion(BuildContext context, int? generacion) {
    return switch (generacion) {
      1 => 'Kanto',
      2 => 'Johto',
      3 => 'Hoenn',
      4 => 'Sinnoh',
      5 => context.tr('Teselia', 'Unova'),
      6 => 'Kalos',
      7 => 'Alola',
      8 => 'Galar',
      9 => 'Paldea',
      _ => context.tr('Sin datos', 'No data'),
    };
  }

  // Traducir los nombres de los grupos de versiones.
  String _nombreJuego(BuildContext context, String version) {
    return switch (version) {
      'red-blue' =>
          context.tr('Rojo / Azul', 'Red / Blue'),

      'yellow' =>
          context.tr('Amarillo', 'Yellow'),

      'gold-silver' =>
          context.tr('Oro / Plata', 'Gold / Silver'),

      'crystal' =>
          context.tr('Cristal', 'Crystal'),

      'ruby-sapphire' =>
          context.tr('Rubí / Zafiro', 'Ruby / Sapphire'),

      'emerald' =>
          context.tr('Esmeralda', 'Emerald'),

      'firered-leafgreen' =>
          context.tr('Rojo Fuego / Verde Hoja',
              'FireRed / LeafGreen'),

      'diamond-pearl' =>
          context.tr('Diamante / Perla', 'Diamond / Pearl'),

      'platinum' =>
          context.tr('Platino', 'Platinum'),

      'heartgold-soulsilver' =>
          context.tr('Oro HeartGold / Plata SoulSilver',
              'HeartGold / SoulSilver'),

      'black-white' =>
          context.tr('Negro / Blanco', 'Black / White'),

      'black-2-white-2' =>
          context.tr('Negro 2 / Blanco 2', 'Black 2 / White 2'),

      'x-y' => 'X / Y',

      'omega-ruby-alpha-sapphire' =>
          context.tr('Rubí Omega / Zafiro Alfa',
              'Omega Ruby / Alpha Sapphire'),

      'sun-moon' =>
          context.tr('Sol / Luna', 'Sun / Moon'),

      'ultra-sun-ultra-moon' =>
          context.tr('Ultrasol / Ultraluna',
              'Ultra Sun / Ultra Moon'),

      'lets-go-pikachu-lets-go-eevee' =>
      "Let's Go, Pikachu! / Let's Go, Eevee!",

      'sword-shield' =>
          context.tr('Espada / Escudo', 'Sword / Shield'),

      'brilliant-diamond-and-shining-pearl' =>
          context.tr('Diamante Brillante / Perla Reluciente',
              'Brilliant Diamond / Shining Pearl'),

      'legends-arceus' =>
          context.tr('Leyendas Pokémon: Arceus',
              'Pokémon Legends: Arceus'),

      'scarlet-violet' =>
          context.tr('Escarlata / Púrpura',
              'Scarlet / Violet'),

      'legends-za' =>
          context.tr('Leyendas Pokémon: Z-A',
              'Pokémon Legends: Z-A'),

      _ => version.replaceAll('-', ' '),
    };
  }

  @override
  Widget build(BuildContext context) {
    final generacion = pokemon.species.generationId;
    final region = _obtenerRegion(context, generacion);

    // Obtener los grupos de versiones sin duplicados.
    final juegos = pokemon.moves
        .map((movimiento) => movimiento.versionGroup)
        .where((version) => version.trim().isNotEmpty)
        .toSet()
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('Región y juegos', 'Region and games'),
          style: Theme.of(context).textTheme.titleLarge,
        ),

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.public),
          title: Text(
            context.tr('Región principal', 'Main region'),
          ),
          subtitle: Text(region),
        ),

        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.layers_outlined),
          title: Text(
            context.tr('Generación', 'Generation'),
          ),
          subtitle: Text(
            generacion?.toString() ??
                context.tr('Sin datos', 'No data'),
          ),
        ),

        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          leading: const Icon(Icons.sports_esports_outlined),
          title: Text(
            context.tr(
              'Juegos registrados',
              'Recorded games',
            ),
          ),
          subtitle: Text(
            context.tr(
              '${juegos.length} grupos de versiones',
              '${juegos.length} version groups',
            ),
          ),
          children: [
            if (juegos.isEmpty)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  context.tr(
                    'No hay juegos registrados',
                    'No recorded games',
                  ),
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr(
                        'Según los movimientos disponibles:',
                        'Based on available moves:',
                      ),
                    ),

                    const SizedBox(height: 8),

                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final juego in juegos)
                          Chip(
                            label: Text(
                              _nombreJuego(context, juego),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
