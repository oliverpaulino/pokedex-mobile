
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/idioma.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../../pokemon/presentation/pokemon_detalle_pantalla.dart';
import 'boton_favorito.dart';
import 'favoritos_provider.dart';

class FavoritosPantalla extends ConsumerWidget {
  const FavoritosPantalla({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritos = ref.watch(pokemonFavoritosProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('Favoritos', 'Favorites'),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            MediaQuery.textScalerOf(context).scale(76),
          ),
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: IndicadorConectividad(),
          ),

        ),
      ),
      body: favoritos.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.tr(
                  'No se pudieron cargar los favoritos',
                  'Could not load favorites',
                ),
                textAlign: TextAlign.center,
              ),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(pokemonFavoritosProvider);
                },
                child: Text(
                  context.tr('Reintentar', 'Retry'),
                ),
              ),
            ],
          ),
        ),
        data: (pokemons) {
          if (pokemons.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.favorite_border,
                      size: 72,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.tr(
                        'No tienes Pokémon favoritos',
                        'You have no favorite Pokémon',
                      ),
                      style: Theme.of(context)
                          .textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      context.tr(
                        'Agrega Pokémon desde el catálogo '
                            'o desde su detalle.',
                        'Add Pokémon from the catalog '
                            'or their details.',
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: pokemons.length,
            itemBuilder: (context, index) {
              final pokemon = pokemons[index];
              final heroTag = 'favoritos-${pokemon.id}';

              final imagen =
              pokemon.imageUrl != null &&
                  pokemon.imageUrl!.isNotEmpty
                  ? pokemon.imageUrl
                  : pokemon.spriteUrl;

              return Card(
                key: ValueKey(pokemon.id),
                child: ListTile(

                  leading: Hero(
                    tag: heroTag,
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: imagen != null && imagen.isNotEmpty
                          ? CachedNetworkImage(
                        imageUrl: imagen,
                        fit: BoxFit.contain,
                        errorWidget: (context, url, error) =>
                        const Icon(Icons.catching_pokemon),
                      )
                          : const Icon(Icons.catching_pokemon),
                    ),
                  ),

                  title: Text(
                    pokemon.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#${pokemon.number.toString().padLeft(4, '0')}',
                      ),
                      Wrap(
                        spacing: 5,
                        children: pokemon.types.map((tipo) {
                          return Chip(
                            label: Text(tipo.name),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  trailing: BotonFavorito(
                    pokemonId: pokemon.id,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            PokemonDetallePantalla(
                              pokemonId: pokemon.id,
                              pokemonLocal: pokemon,
                              heroTag: heroTag,
                            ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
