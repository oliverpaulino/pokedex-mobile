import '../../domain/failures.dart';
import '../graphql/__generated__/pokemon_catalog.data.gql.dart';

class PokemonCatalogDto {
  final List<PokemonDto> pokemons;
  final int totalCount;

  const PokemonCatalogDto({
    required this.pokemons,
    required this.totalCount,
  });

  factory PokemonCatalogDto.fromGraphql(GPokemonCatalogData data) {
    final totalCount = data.pokemon_aggregate.aggregate?.count;

    if (totalCount == null) {
      throw const PartialResponseFailure(
        'La respuesta no contiene el total del catalogo',
      );
    }

    return PokemonCatalogDto(
      pokemons:
      data.pokemon.map(PokemonDto.fromGraphql).toList(growable: false),
      totalCount: totalCount,
    );
  }
}

class PokemonDto {
  final int id;
  final String name;
  final List<PokemonTypeDto> types;
  final String? artworkUrl;
  final String? frontUrl;
  final CatalogPokemonStatsDto? stats;
  final int? speciesId;
  final String? speciesName;
  final int? generationId;

  const PokemonDto({
    required this.id,
    required this.name,
    required this.types,
    this.artworkUrl,
    this.frontUrl,
    this.stats,
    this.speciesId,
    this.speciesName,
    this.generationId,
  });

  factory PokemonDto.fromGraphql(GPokemonCatalogData_pokemon data) {
    final types = data.pokemontypes
        .where((entry) => entry.type != null)
        .map(
          (entry) => PokemonTypeDto(
        id: entry.type!.id,
        name: entry.type!.name,
        slot: entry.slot,
      ),
    )
        .toList();

    types.sort((a, b) => a.slot.compareTo(b.slot));

    final sprites =
    data.pokemonsprites.isEmpty ? null : data.pokemonsprites.first;

    return PokemonDto(
      id: data.id,
      name: data.name,
      types: List.unmodifiable(types),
      artworkUrl: _cleanUrl(sprites?.artwork.value),
      frontUrl: _cleanUrl(sprites?.front.value),
      stats: CatalogPokemonStatsDto.fromGraphql(data.stats),
      speciesId: data.species?.id,
      speciesName: data.species?.name,
      generationId: data.species?.generation_id,
    );
  }

  String? get preferredImageUrl => artworkUrl ?? frontUrl;

  static String? _cleanUrl(String? value) {
    final trimmed = value?.trim();

    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }

    return trimmed;
  }
}

class PokemonTypeDto {
  final int id;
  final String name;
  final int slot;

  const PokemonTypeDto({
    required this.id,
    required this.name,
    required this.slot,
  });
}

class CatalogPokemonStatsDto {
  final int hp;
  final int attack;
  final int defense;
  final int specialAttack;
  final int specialDefense;
  final int speed;

  const CatalogPokemonStatsDto({
    required this.hp,
    required this.attack,
    required this.defense,
    required this.specialAttack,
    required this.specialDefense,
    required this.speed,
  });

  static CatalogPokemonStatsDto? fromGraphql(
      Iterable<GPokemonCatalogData_pokemon_stats> rows,
      ) {
    final values = <String, int>{};

    for (final row in rows) {
      final name = row.stat?.name.trim().replaceAll('_', '-');

      if (name != null) {
        values[name] = row.base_stat;
      }
    }

    const requiredStats = [
      'hp',
      'attack',
      'defense',
      'special-attack',
      'special-defense',
      'speed',
    ];

    // No guardar estadisticas parciales.
    if (!requiredStats.every(values.containsKey)) {
      return null;
    }

    return CatalogPokemonStatsDto(
      hp: values['hp']!,
      attack: values['attack']!,
      defense: values['defense']!,
      specialAttack: values['special-attack']!,
      specialDefense: values['special-defense']!,
      speed: values['speed']!,
    );
  }
}
