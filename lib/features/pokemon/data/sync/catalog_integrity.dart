import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/database/app_database.dart'
    hide Pokemon, PokemonType;
import '../../domain/entities.dart';
import '../dto/pokemon_detail_dto.dart';

class CatalogIntegrity {
  final AppDatabase db;

  const CatalogIntegrity(this.db);

  String hash(List<Object?> data) {
    return sha256.convert(utf8.encode(jsonEncode(data))).toString();
  }

  Future<bool> needsRestore(
      Pokemon pokemon, {
        bool isDefault = true,
        List<int>? typeSlots,
      }) async {
    final rows = await db.customSelect(
      '''
      SELECT
        p.id,
        p.national_dex_number AS number,
        p.name,
        p.is_default,
        p.image_url,
        p.sprite_url,
        p.species_id,
        s.name AS species_name,
        s.generation_id,
        ps.hp,
        ps.attack,
        ps.defense,
        ps.special_attack,
        ps.special_defense,
        ps.speed,
        pt.type_id,
        pt.slot,
        t.name AS type_name
      FROM pokemon p
      LEFT JOIN pokemon_species s ON s.id = p.species_id
      LEFT JOIN pokemon_stats ps ON ps.pokemon_id = p.id
      LEFT JOIN pokemon_type pt ON pt.pokemon_id = p.id
      LEFT JOIN type t ON t.id = pt.type_id
      WHERE p.id = ?
      ORDER BY pt.slot ASC
      ''',
      variables: [Variable.withInt(pokemon.id)],
    ).get();

    if (rows.isEmpty) {
      return true;
    }

    final row = rows.first;
    final stats = pokemon.baseStats;

    final hasSpecies = pokemon.speciesId != null &&
        pokemon.speciesName != null &&
        pokemon.speciesName!.isNotEmpty;

    final remoteData = <Object?>[
      pokemon.id,
      pokemon.number,
      pokemon.name,
      isDefault,
      pokemon.imageUrl,
      pokemon.spriteUrl,
      if (hasSpecies) ...[
        pokemon.speciesId,
        pokemon.speciesName,
        pokemon.generationId,
      ],
      if (stats != null) ...[
        stats.hp,
        stats.attack,
        stats.defense,
        stats.specialAttack,
        stats.specialDefense,
        stats.speed,
      ],
      [
        for (var i = 0; i < pokemon.types.length; i++)
          [
            typeSlots?[i] ?? i + 1,
            pokemon.types[i].id,
            pokemon.types[i].name,
          ],
      ],
    ];

    final localData = <Object?>[
      row.read<int>('id'),
      row.read<int>('number'),
      row.read<String>('name'),
      row.read<bool>('is_default'),
      row.readNullable<String>('image_url'),
      row.readNullable<String>('sprite_url'),
      if (hasSpecies) ...[
        row.readNullable<int>('species_id'),
        row.readNullable<String>('species_name'),
        row.readNullable<int>('generation_id'),
      ],
      if (stats != null) ...[
        row.readNullable<int>('hp'),
        row.readNullable<int>('attack'),
        row.readNullable<int>('defense'),
        row.readNullable<int>('special_attack'),
        row.readNullable<int>('special_defense'),
        row.readNullable<int>('speed'),
      ],
      [
        for (final type in rows)
          if (type.readNullable<int>('type_id') != null)
            [
              type.read<int>('slot'),
              type.read<int>('type_id'),
              type.readNullable<String>('type_name'),
            ],
      ],
    ];

    final localHash = hash(localData);
    final remoteHash = hash(remoteData);

    if (localHash == remoteHash) {
      return false;
    }

    debugPrint(
      'Diferencia detectada en Pokemon ${pokemon.id}. '
          'Restaurando desde PokeAPI.\n'
          'Hash local: $localHash\n'
          'Hash remoto: $remoteHash',
    );

    return true;
  }

  Future<bool> checkDetail(PokemonDetailDto dto) {
    final stats = dto.stats;

    final pokemon = Pokemon(
      id: dto.id,
      number: dto.species.id,
      name: dto.name,
      imageUrl: dto.preferredImageUrl,
      spriteUrl: dto.frontUrl,
      speciesId: dto.species.id,
      speciesName: dto.species.name,
      generationId: dto.species.generationId,
      types: dto.types
          .map(
            (type) => PokemonType(
          id: type.id,
          name: type.name,
        ),
      )
          .toList(),
      baseStats: stats == null
          ? null
          : PokemonBaseStats(
        hp: stats.hp,
        attack: stats.attack,
        defense: stats.defense,
        specialAttack: stats.specialAttack,
        specialDefense: stats.specialDefense,
        speed: stats.speed,
      ),
    );

    return needsRestore(
      pokemon,
      isDefault: dto.isDefault,
      typeSlots: dto.types.map((type) => type.slot).toList(),
    );
  }
}
