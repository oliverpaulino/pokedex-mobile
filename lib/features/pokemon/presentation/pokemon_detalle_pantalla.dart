import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex/core/localization/idioma.dart';
import 'package:pokedex/features/favorites/presentation/boton_favorito.dart';
import 'package:pokedex/features/pokemon/domain/entities.dart';
import 'package:pokedex/features/pokemon/domain/pokemon_detail.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_abilities_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_card_compartible.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_evolutions_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_matchups_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_moves_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_region_juegos_widget.dart';
import 'package:pokedex/features/pokemon/presentation/widgets/pokemon_stats_widget.dart';

import '../../../app/providers.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../domain/failures.dart';
import 'pokemon_detail_provider.dart';

class PokemonDetallePantalla extends ConsumerStatefulWidget {
  final int pokemonId;
  final Pokemon? pokemonLocal;
  final String? heroTag;

  const PokemonDetallePantalla({
    super.key,
    required this.pokemonId,
    this.pokemonLocal,
    this.heroTag,

  });

  @override
  ConsumerState<PokemonDetallePantalla> createState() =>
      _PokemonDetallePantallaState();
}

class _PokemonDetallePantallaState
    extends ConsumerState<PokemonDetallePantalla> {
  bool _actualizando = false;
  bool _shiny = false;
  String? _errorActualizacion;


  String _mensajeErrorDetalle(AppFailure error) {
    return switch (error.code) {
      'network' => context.tr(
        'Sin conexión a Internet.',
        'No internet connection.',
      ),

      'timeout' => context.tr(
        'La API tardó demasiado en responder.',
        'The API took too long to respond.',
      ),

      'graphql' => context.tr(
        'El servicio de PokeAPI no está disponible.',
        'The PokeAPI service is unavailable.',
      ),

      'partial_response' => context.tr(
        'La API devolvió información incompleta.',
        'The API returned incomplete information.',
      ),

      'rate_limit' => context.tr(
        'Demasiadas solicitudes. Inténtalo más tarde.',
        'Too many requests. Try again later.',
      ),

      'database' => context.tr(
        'No se pudieron guardar los datos del Pokémon.',
        'Could not save Pokémon data.',
      ),

      _ => context.tr(
        'No se pudo actualizar el Pokémon.',
        'Could not update Pokémon.',
      ),
    };
  }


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

    final lang = Localizations.localeOf(context).languageCode;

    setState(() {
      _actualizando = true;
      _errorActualizacion = null;
    });

    try {
      // Consultar GraphQL y guardar los datos en SQLite.
      await ref
          .read(pokemonDetailRepositoryProvider)
          .refreshDetail(widget.pokemonId, lang: lang);
    } on AppFailure catch (error) {
      if (!mounted) return;

      setState(() {
        _errorActualizacion = _mensajeErrorDetalle(error);
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _errorActualizacion = context.tr(
          'No se pudo actualizar el Pokémon',
          'Could not update Pokémon',
        );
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

  Widget _cargandoImagen() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _mostrarSprite(String? spriteUrl) {
    if (spriteUrl == null || spriteUrl.isEmpty) {
      return _placeholder();
    }

    return CachedNetworkImage(
      imageUrl: spriteUrl,
      fit: BoxFit.contain,
      placeholder: (context, url) => _cargandoImagen(),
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
      placeholder: (context, url) => _cargandoImagen(),
      errorWidget: (context, url, error) {
        return _mostrarSprite(
          spriteUrl == imageUrl ? null : spriteUrl,
        );
      },
    );
  }
  Widget _mostrarImagenHero(
      String? imageUrl,
      String? spriteUrl,
      ) {
    final imagen = SizedBox(
      height: 220,
      width: double.infinity,
      child: _mostrarImagen(
        imageUrl,
        spriteUrl,
      ),
    );

    final tag = widget.heroTag;

    if (tag == null) {
      return imagen;
    }

    return Hero(
      tag: tag,
      child: imagen,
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
    final sinDatosLabel = context.tr('Sin datos', 'No data');

    final arteShiny = ficha?.shinyArtworkUrl;
    final spriteShiny = ficha?.shinySpriteUrl;
    final tieneShiny = (arteShiny?.isNotEmpty ?? false) ||
        (spriteShiny?.isNotEmpty ?? false);
    final verShiny = _shiny && tieneShiny;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (_actualizando) const LinearProgressIndicator(),

        if (_errorActualizacion != null) ...[
          Text(_errorActualizacion!),
          TextButton(
            onPressed: _actualizarDetalle,
            child: Text(context.tr('Reintentar', 'Retry')),
          ),
        ],


        Semantics(
          image: true,
          label: context.tr(
            'Imagen de $nombre',
            'Image of $nombre',
          ),
          child: _mostrarImagenHero(
            verShiny ? arteShiny : imageUrl,
            verShiny ? spriteShiny : spriteUrl,
          ),
        ),

        if (tieneShiny)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.tr('Mostrar shiny', 'Show shiny'),
            ),
            value: verShiny,
            onChanged: (valor) {
              setState(() => _shiny = valor);
            },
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

// Botón para abrir la tarjeta compartible.
        OutlinedButton.icon(
          icon: const Icon(Icons.share),
          label: Text(
            context.tr('Compartir Pokémon', 'Share Pokémon'),
          ),
          onPressed: () {
            showDialog<void>(
              context: context,
              builder: (context) {
                return Dialog(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: PokemonCardCompartible(
                      nombre: nombre,
                      numero: numero,
                      tipos: tipos,
                      stats: stats,
                      imagen: _mostrarImagen(
                        verShiny ? arteShiny : imageUrl,
                        verShiny ? spriteShiny : spriteUrl,
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),


        // Selector de formas / variantes.
        if (ficha != null && ficha.variants.length > 1) ...[
          const SizedBox(height: 12),
          DropdownButton<int>(
            isExpanded: true,
            value: ficha.variants.any((v) => v.id == ficha.id)
                ? ficha.id
                : null,
            items: [
              for (final forma in ficha.variants)
                DropdownMenuItem(
                  value: forma.id,
                  child: Text(forma.name.replaceAll('-', ' ')),
                ),
            ],
            onChanged: (id) {
              if (id == null || id == ficha.id) return;
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => PokemonDetallePantalla(pokemonId: id),
                ),
              );
            },
          ),
        ],

        // Datos físicos.
        if (ficha != null) ...[
          const SizedBox(height: 16),
          Text(
            context.tr('Datos físicos', 'Physical Data'),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            ficha.heightDecimeters > 0
                ? '${context.tr('Altura:', 'Height:')} ${(ficha.heightDecimeters / 10).toStringAsFixed(1)} m'
                : '${context.tr('Altura:', 'Height:')} $sinDatosLabel',
          ),
          Text(
            ficha.weightHectograms > 0
                ? '${context.tr('Peso:', 'Weight:')} ${(ficha.weightHectograms / 10).toStringAsFixed(1)} kg'
                : '${context.tr('Peso:', 'Weight:')} $sinDatosLabel',
          ),
          Text(
            ficha.species.eggGroups.isEmpty
                ? '${context.tr('Grupos huevo:', 'Egg Groups:')} $sinDatosLabel'
                : '${context.tr('Grupos huevo:', 'Egg Groups:')} ${ficha.species.eggGroups.join(', ')}',
          ),
        ],
        // Región y juegos.
        if (ficha != null) ...[
          const SizedBox(height: 24),

          PokemonRegionJuegosWidget(
            pokemon: ficha,
          ),
        ],
        // Estadísticas base.
        const SizedBox(height: 24),

        if (stats != null)
          PokemonStatsWidget(stats: stats)
        else if (_actualizando)
          Text(
            context.tr(
              'Cargando estadísticas...',
              'Loading stats...',
            ),
          )
        else
          Text(
            context.tr(
              'Estadísticas base',
              'Base Stats',
            ),
          ),

        // Habilidades.
        const SizedBox(height: 24),

        if (abilities.isEmpty && _actualizando)
          Text(
            context.tr(
              'Cargando habilidades...',
              'Loading abilities...',
            ),
          )
        else
          PokemonAbilitiesWidget(abilities: abilities),

        // Evoluciones.
        const SizedBox(height: 24),

        if (evolutions != null)
          PokemonEvolutionsWidget(evolutions: evolutions)
        else if (_actualizando)
          Text(
            context.tr(
              'Cargando evoluciones...',
              'Loading evolutions...',
            ),
          )
        else
          Text(
            context.tr(
              'Evoluciones no disponibles',
              'Evolutions unavailable',
            ),
          ),

        // Movimientos.
        const SizedBox(height: 24),

        if (moves.isEmpty && _actualizando)
          Text(
            context.tr(
              'Cargando movimientos...',
              'Loading moves...',
            ),
          )
        else
          PokemonMovesWidget(moves: moves),

        // Debilidades y resistencias.
        const SizedBox(height: 24),

        if (multiplicadores.isEmpty && _actualizando)
          Text(
            context.tr(
              'Cargando debilidades y resistencias...',
              'Loading weaknesses and resistances...',
            ),
          )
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

        actions: [
          if (widget.pokemonLocal != null ||
              detalle.asData?.value != null)
            BotonFavorito(
              pokemonId: widget.pokemonId,
            ),
        ],

        // Mantener el resto del AppBar.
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
              child: Text(context.tr('Reintentar', 'Retry')),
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
                Text(
                  context.tr(
                    'Pokémon no disponible entre los datos descargados',
                    'Pokémon not available among downloaded data',
                  ),
                  textAlign: TextAlign.center,
                ),
                if (_errorActualizacion != null)
                  Text(_errorActualizacion!),
                ElevatedButton(
                  onPressed: _actualizarDetalle,
                  child: Text(context.tr('Reintentar', 'Retry')),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}