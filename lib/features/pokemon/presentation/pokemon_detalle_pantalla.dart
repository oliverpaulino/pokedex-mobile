import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex/core/localization/idioma.dart';
import 'package:pokedex/features/pokemon/domain/entities.dart';
import 'package:pokedex/features/pokemon/domain/pokemon_detail.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_abilities_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_evolutions_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_matchups_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_moves_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_stats_widget.dart';

import '../../../app/providers.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../domain/failures.dart';
import 'pokemon_detail_provider.dart';

class PokemonDetallePantalla extends ConsumerStatefulWidget {
  final int pokemonId;
  final Pokemon? pokemonLocal;

  const PokemonDetallePantalla({
    super.key,
    required this.pokemonId,
    this.pokemonLocal,
  });

  @override
  ConsumerState<PokemonDetallePantalla> createState() =>
      _PokemonDetallePantallaState();
}

class _PokemonDetallePantallaState
    extends ConsumerState<PokemonDetallePantalla> {
  bool _actualizando = false;
  String? _errorActualizacion;

  @override
  void initState() {
    super.initState();

    // Actualizar el detalle sin bloquear la pantalla.
    unawaited(
      Future<void>.microtask(_actualizarDetalle),
    );
  }

  Future<void> _actualizarDetalle() async {
    // Evitar solicitudes duplicadas desde esta pantalla.
    if (!mounted || _actualizando) return;

    setState(() {
      _actualizando = true;
      _errorActualizacion = null;
    });

    try {
      // Consultar GraphQL y guardar los datos en SQLite.
      await ref
          .read(pokemonDetailRepositoryProvider)
          .refreshDetail(widget.pokemonId);
    } on AppFailure catch (error) {
      if (!mounted) return;

      setState(() {
        _errorActualizacion = error.message;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _errorActualizacion = 'No se pudo actualizar el Pokémon';
      });
    } finally {
      // Finalizar la actualización, incluso si ocurrió un error.
      if (mounted) {
        setState(() {
          _actualizando = false;
        });
      }
    }
  }

  Widget _placeholder() {
    return const Icon(
      Icons.catching_pokemon,
      size: 100,
      color: Colors.grey,
    );
  }

  Widget _mostrarSprite(String? spriteUrl) {
    if (spriteUrl == null || spriteUrl.isEmpty) {
      return _placeholder();
    }

    return CachedNetworkImage(
      imageUrl: spriteUrl,
      fit: BoxFit.contain,
      placeholder: (context, url) => _placeholder(),
      errorWidget: (context, url, error) => _placeholder(),
    );
  }

  Widget _mostrarImagen(
    String? imageUrl,
    String? spriteUrl,
  ) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return _mostrarSprite(spriteUrl);
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.contain,
      placeholder: (context, url) => _placeholder(),
      errorWidget: (context, url, error) {
        return _mostrarSprite(
          spriteUrl == imageUrl ? null : spriteUrl,
        );
      },
    );
  }

  Widget _mostrarIdentidad(
    String nombre,
    int numero,
    List<PokemonType> tipos, {
    String? imageUrl,
    String? spriteUrl,
    PokemonDetail? ficha,
    PokemonDetailStats? stats,
    List<PokemonAbility> abilities = const [],
    List<PokemonEvolution>? evolutions,
    List<PokemonMove> moves = const [],
    Map<String, double> multiplicadores = const {},
  }) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (_actualizando) const LinearProgressIndicator(),

        if (_errorActualizacion != null) ...[
          Text(_errorActualizacion!),
          TextButton(
            onPressed: _actualizarDetalle,
            child: const Text('Reintentar'),
          ),
        ],

        SizedBox(
          height: 220,
          child: _mostrarImagen(imageUrl, spriteUrl),
        ),

        Text(
          nombre,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text('#${numero.toString().padLeft(4, '0')}'),

        Wrap(
          spacing: 8,
          children: tipos.map((tipo) {
            return Chip(
              label: Text(tipo.name),
            );
          }).toList(),
        ),

        if (ficha != null) ...[
          const SizedBox(height: 16),
          Text(
            'Datos físicos',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(ficha.heightDecimeters > 0
              ? 'Altura: ${(ficha.heightDecimeters / 10).toStringAsFixed(1)} m'
              : 'Altura: Sin datos'),
          Text(ficha.weightHectograms > 0
              ? 'Peso: ${(ficha.weightHectograms / 10).toStringAsFixed(1)} kg'
              : 'Peso: Sin datos'),
          Text(ficha.species.eggGroups.isEmpty
              ? 'Grupos huevo: Sin datos'
              : 'Grupos huevo: ${ficha.species.eggGroups.join(', ')}'),
        ],

// Estadísticas base.
        const SizedBox(height: 24),

        if (stats != null)
          PokemonStatsWidget(stats: stats)
        else if (_actualizando)
          const Text('Cargando estadísticas...')
        else
          const Text('Estadísticas no disponibles'),

// Habilidades.
        const SizedBox(height: 24),

        if (abilities.isEmpty && _actualizando)
          const Text('Cargando habilidades...')
        else
          PokemonAbilitiesWidget(abilities: abilities),

// Evoluciones.
        const SizedBox(height: 24),

        if (evolutions != null)
          PokemonEvolutionsWidget(evolutions: evolutions)
        else if (_actualizando)
          const Text('Cargando evoluciones...')
        else
          const Text('Evoluciones no disponibles'),

// Movimientos.
        const SizedBox(height: 24),

        if (moves.isEmpty && _actualizando)
          const Text('Cargando movimientos...')
        else
          PokemonMovesWidget(moves: moves),

        // Debilidades y resistencias.
        const SizedBox(height: 24),

        if (multiplicadores.isEmpty && _actualizando)
          const Text('Cargando debilidades y resistencias...')
        else
          PokemonMatchupsWidget(
            multiplicadores: multiplicadores,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Observar los datos locales del Pokémon.
    final detalle = ref.watch(
      pokemonDetailProvider(widget.pokemonId),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('Detalle Pokémon', 'Pokémon Details'),
        ),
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
        loading: () {
          final local = widget.pokemonLocal;

          if (local != null) {
            return _mostrarIdentidad(
              local.name,
              local.number,
              local.types,
              imageUrl: local.imageUrl,
              spriteUrl: local.spriteUrl,
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
        error: (error, stackTrace) {
          debugPrint('Error leyendo detalle local: $error');

          final local = widget.pokemonLocal;

          if (local != null) {
            return _mostrarIdentidad(
              local.name,
              local.number,
              local.types,
              imageUrl: local.imageUrl,
              spriteUrl: local.spriteUrl,
            );
          }

          return Center(
            child: ElevatedButton(
              onPressed: () {
                ref.invalidate(
                  pokemonDetailProvider(widget.pokemonId),
                );
                _actualizarDetalle();
              },
              child: const Text('Reintentar'),
            ),
          );
        },
        data: (pokemon) {
          if (pokemon != null) {
            return _mostrarIdentidad(
              pokemon.name,
              pokemon.number,
              pokemon.types,
              imageUrl: pokemon.imageUrl,
              spriteUrl: pokemon.spriteUrl,
              ficha: pokemon,
              stats: pokemon.stats,
              abilities: pokemon.abilities,
              evolutions: pokemon.species.evolutionChainId != null
                  ? pokemon.evolutions
                  : null,
              moves: pokemon.moves,
              multiplicadores: pokemon.multiplicadoresDano,
            );
          }

          final local = widget.pokemonLocal;

          if (local != null) {
            return _mostrarIdentidad(
              local.name,
              local.number,
              local.types,
              imageUrl: local.imageUrl,
              spriteUrl: local.spriteUrl,
            );
          }

          if (_actualizando) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Pokémon no disponible entre los datos descargados',
                  textAlign: TextAlign.center,
                ),
                if (_errorActualizacion != null) Text(_errorActualizacion!),
                ElevatedButton(
                  onPressed: _actualizarDetalle,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
