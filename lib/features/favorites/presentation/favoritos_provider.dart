
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../pokemon/domain/entities.dart';

final favoritosProvider = StreamProvider<List<int>>((ref) {
  return ref.watch(favoriteRepositoryProvider).watchFavorites();
});

final pokemonFavoritosProvider =
StreamProvider<List<Pokemon>>((ref) {
  return ref
      .watch(pokemonRepositoryProvider)
      .watchFavoritePokemon();
});
