import 'package:pokedex/features/pokemon/domain/pokemon_orden.dart';

import 'entities.dart';

abstract class PokemonRepository {
  Stream<List<Pokemon>> watchPokemon({
    String search = '',
    int? tipoId,
    int? generacionId,
    OrdenPokemon orden = OrdenPokemon.numero,
    bool ascendente = true,
  });

  Future<Pokemon?> getPokemon(int id);

  Future<void> savePokemon(List<Pokemon> pokemon);
  Stream<List<Pokemon>> watchFavoritePokemon();
}
