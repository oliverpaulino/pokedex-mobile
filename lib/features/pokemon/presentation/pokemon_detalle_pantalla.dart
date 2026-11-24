
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/indicador_conectividad.dart';
import 'pokemon_detail_provider.dart';

class PokemonDetallePantalla extends ConsumerWidget {
  final int pokemonId;

  const PokemonDetallePantalla({
    super.key,
    required this.pokemonId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detalle = ref.watch(pokemonDetailProvider(pokemonId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle Pokémon'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: Padding(
            padding: EdgeInsets.all(12),
            child: IndicadorConectividad(),
          ),
        ),
      ),
      body: detalle.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => const Center(
          child: Text('No se pudo cargar el Pokémon'),
        ),
        data: (pokemon) {
          if (pokemon == null) {
            return const Center(
              child: Text('Pokémon no descargado'),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                pokemon.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '#${pokemon.number.toString().padLeft(4, '0')}',
              ),
              Wrap(
                spacing: 8,
                children: pokemon.types.map((tipo) {
                  return Chip(
                    label: Text(tipo.name),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}
