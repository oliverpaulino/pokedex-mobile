
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/localization/idioma.dart';
import 'favoritos_provider.dart';

class BotonFavorito extends ConsumerWidget {
  final int pokemonId;

  const BotonFavorito({
    super.key,
    required this.pokemonId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritos = ref.watch(favoritosProvider);

    final esFavorito =
        favoritos.asData?.value.contains(pokemonId) ?? false;

    return IconButton(
      tooltip: esFavorito
          ? context.tr('Quitar de favoritos', 'Remove from favorites')
          : context.tr('Agregar a favoritos', 'Add to favorites'),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) {
          return ScaleTransition(
            scale: animation,
            child: child,
          );
        },
        child: Icon(
          esFavorito
              ? Icons.favorite
              : Icons.favorite_border,
          key: ValueKey(esFavorito),
          color: esFavorito ? Colors.red : null,
        ),
      ),
      onPressed: favoritos.asData == null
          ? null
          : () async {
        final repository =
        ref.read(favoriteRepositoryProvider);

        try {
          if (esFavorito) {
            await repository.removeFavorite(pokemonId);
          } else {
            await repository.addFavorite(pokemonId);
          }
        } catch (_) {
          if (!context.mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.tr(
                  'No se pudo actualizar el favorito',
                  'Could not update favorite',
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
