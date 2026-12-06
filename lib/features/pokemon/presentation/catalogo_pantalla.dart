
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pokedex/features/favorites/presentation/boton_favorito.dart';
import 'package:pokedex/features/pokemon/data/sync/connection_checker.dart';
import 'package:pokedex/features/pokemon/domain/pokemon_orden.dart';
import 'package:pokedex/features/pokemon/presentation/catalogo_filtros_provider.dart';
import 'package:pokedex/features/pokemon/presentation/pokemon_detalle_pantalla.dart';

import '../../../app/providers.dart';
import '../../../core/localization/idioma.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../domain/catalog_load.dart';
import 'catalogo_error_banner.dart';
import 'catalogo_provider.dart';

class CatalogoPantalla extends ConsumerStatefulWidget {
  const CatalogoPantalla({super.key});

  @override
  ConsumerState<CatalogoPantalla> createState() =>
      _CatalogoPantallaState();
}

class _CatalogoPantallaState extends ConsumerState<CatalogoPantalla> {
  final TextEditingController _busquedaController =
  TextEditingController();

  bool _preferenciasListas = false;

  Timer? _debounce;

  void _buscarPokemon(String texto) {
    // Cancelamos la búsqueda anterior.
    _debounce?.cancel();

    // Esperamos 400 ms desde la última tecla.
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      ref
          .read(filtrosCatalogoProvider.notifier)
          .cambiarBusqueda(texto.trim());
    });
  }

  Future<void> _abrirPokemonPorId() async {
    String texto = '';
    final formulario = GlobalKey<FormState>();

    final id = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            context.tr(
              'Abrir Pokémon por ID',
              'Open Pokémon by ID',
            ),
          ),
          content: Form(
            key: formulario,
            child: TextFormField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: context.tr(
                  'ID del Pokémon',
                  'Pokémon ID',
                ),
              ),
              onChanged: (valor) {
                texto = valor;
              },
              validator: (valor) {
                final numero = int.tryParse(valor ?? '');

                if (numero == null || numero <= 0) {
                  return context.tr(
                    'Introduce un ID válido',
                    'Enter a valid ID',
                  );
                }

                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                context.tr('Cancelar', 'Cancel'),
              ),
            ),
            TextButton(
              onPressed: () {
                if (formulario.currentState!.validate()) {
                  Navigator.pop(
                    context,
                    int.parse(texto),
                  );
                }
              },
              child: Text(
                context.tr('Abrir', 'Open'),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted || id == null) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PokemonDetallePantalla(
          pokemonId: id,
        ),
      ),
    );
  }

  Future<void> _restaurarPreferencias() async {
    try {
      // Recuperar los valores guardados desde SQLite.
      await ref.read(filtrosCatalogoProvider.notifier).cargar();

      if (!mounted) return;

      // Restaurar el texto visible del buscador.
      final filtros = ref.read(filtrosCatalogoProvider);

      _busquedaController.text = filtros.busqueda;
    } catch (error) {
      debugPrint('Error restaurando preferencias: $error');
    } finally {
      if (mounted) {
        setState(() {
          _preferenciasListas = true;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();

    // La sincronización automática la coordina CatalogSyncScheduler.
    unawaited(_restaurarPreferencias());
  }

  Future<void> _actualizarCatalogo() async {
    // La lista sigue mostrando los datos de SQLite durante la sincronización.
    await ref.read(catalogLoaderProvider).load();
  }

  Widget _refrescable(Widget child) {
    return RefreshIndicator(
      onRefresh: _actualizarCatalogo,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child:  ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _busquedaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtros = ref.watch(filtrosCatalogoProvider);
    final busqueda = filtros.busqueda;
    final estado = ref.watch(catalogoStateProvider(busqueda));
    final conexion = ref.watch(connectionStatusProvider);
    final sinInternet = conexion == ConnectionStatus.offline;

    final hayFiltrosActivos = busqueda.isNotEmpty ||
        filtros.tipoId != null ||
        filtros.generacionId != null;

    final carga = ref.watch(catalogLoadStatusProvider);
    final load = carga.asData?.value ?? const CatalogLoadInfo();

    // El catálogo está completo si existe una sincronización registrada.
    final catalogoIncompleto = load.lastSuccessAt == null;

    Widget contenido;

    // 1. Estado de carga.
    if (estado.status == CatalogoStatus.loading) {
      contenido = const Center(
        child: CircularProgressIndicator(),
      );

      // 2. Estado vacío.

    } else if (estado.status == CatalogoStatus.empty) {
      contenido = _refrescable(
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  hayFiltrosActivos
                      ? Icons.search_off
                      : sinInternet
                      ? Icons.wifi_off
                      : Icons.catching_pokemon,
                  size: 56,
                  color: Theme.of(context)
                      .colorScheme.onSurfaceVariant,
                ),

                const SizedBox(height: 16),

                Text(
                  hayFiltrosActivos
                      ? context.tr(
                    'No hay coincidencias entre los Pokémon descargados.',
                    'No matches among downloaded Pokémon.',
                  )
                      : context.tr(
                    'Todavía no hay Pokémon guardados',
                    'No Pokémon have been saved yet',
                  ),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),

                const SizedBox(height: 8),

                if (hayFiltrosActivos && catalogoIncompleto)
                  Text(
                    context.tr(
                      'El Pokémon podría existir en PokeAPI, '
                          'pero todavía no estar descargado.',
                      'The Pokémon may exist in PokeAPI '
                          'but may not have been downloaded yet.',
                    ),
                    textAlign: TextAlign.center,
                  ),

                if (sinInternet)
                  Text(
                    context.tr(
                      'Conéctate a Internet para descargar más Pokémon.',
                      'Connect to the internet to download more Pokémon.',
                    ),
                    textAlign: TextAlign.center,
                  ),

                const SizedBox(height: 16),

                if (hayFiltrosActivos)
                  OutlinedButton.icon(
                    icon: const Icon(Icons.filter_alt_off),
                    label: Text(
                      context.tr(
                        'Limpiar filtros',
                        'Clear filters',
                      ),
                    ),
                    onPressed: () {
                      _debounce?.cancel();
                      _busquedaController.clear();

                      ref
                          .read(filtrosCatalogoProvider.notifier)
                          .limpiar();
                    },
                  ),

                if (!sinInternet)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: Text(
                      context.tr('Reintentar', 'Retry'),
                    ),
                    onPressed: _actualizarCatalogo,
                  ),
              ],
            ),
          ),
        ),
      );


      // 3. Estado de error.
    } else if (estado.status == CatalogoStatus.error) {
      contenido = _refrescable(
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                context.tr(
                  'No se pudo cargar el catálogo.',
                  'Unable to load the catalog.',
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(
                    catalogoStreamProvider(busqueda),
                  );
                },
                child: Text(
                  context.tr('Reintentar', 'Retry'),
                ),
              ),
            ],
          ),
        ),
      );

      // 4. Estado de éxito.
    } else {
      contenido = RefreshIndicator(
        onRefresh: _actualizarCatalogo,
        child: ListView.builder(
          key: const Key('lista_pokemon'),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: estado.pokemons.length,
          itemBuilder: (context, index) {
            final pokemon = estado.pokemons[index];
            final heroTag = 'catalogo-${pokemon.id}';

            return Card(
              child: ListTile(
                trailing: BotonFavorito(
                  pokemonId: pokemon.id,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PokemonDetallePantalla(
                        pokemonId: pokemon.id,
                        pokemonLocal: pokemon,
                        heroTag: heroTag,
                      ),
                    ),
                  );
                },

                leading: Hero(
                  tag: heroTag,
                  child: SizedBox(
                    width: 60,
                    height: 60,
                    child: pokemon.imageUrl != null &&
                        pokemon.imageUrl!.isNotEmpty
                        ? CachedNetworkImage(
                      imageUrl: pokemon.imageUrl!,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(),
                      ),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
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
              ),
            );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokédex'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: context.tr(
              'Abrir Pokémon por ID',
              'Open Pokémon by ID',
            ),
            icon: const Icon(Icons.tag),
            onPressed: _abrirPokemonPorId,
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: IndicadorConectividad(),
          ),
        ),
      ),
      body: !_preferenciasListas
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Column(
        children: [
          if (load.status == CatalogLoadStatus.failed)
            CatalogoErrorBanner(
              info: load,
              onRetry: () => ref
                  .read(catalogLoaderProvider)
                  .load(),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _busquedaController,
              decoration: InputDecoration(
                hintText: context.tr(
                  'Buscar por nombre o número',
                  'Search by name or number',
                ),
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: _buscarPokemon,
            ),
          ),
          if (catalogoIncompleto)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.tr(
                        'Catálogo local incompleto. '
                            'Solo se muestran los Pokémon descargados.',
                        'Incomplete local catalog. '
                            'Only downloaded Pokémon are displayed.',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              children: [
                // Elegir el tipo.
                DropdownButton<int?>(
                  value: filtros.tipoId,
                  hint: Text(
                    context.tr(
                      'Todos los tipos',
                      'All types',
                    ),
                  ),
                  items: [
                    DropdownMenuItem<int?>(
                      value: null,
                      child: Text(
                        context.tr(
                          'Todos los tipos',
                          'All types',
                        ),
                      ),
                    ),
                    ...tiposPokemon.entries.map(
                          (tipo) => DropdownMenuItem<int?>(
                        value: tipo.key,
                        child: Text(nombreTipoPokemon(context, tipo.key)),
                      ),
                    ),
                  ],
                  onChanged: (tipoId) {
                    ref
                        .read(filtrosCatalogoProvider.notifier)
                        .cambiarTipo(tipoId);
                  },
                ),

                const SizedBox(width: 16),

                // Elegir la generación.
                DropdownButton<int?>(
                  value: filtros.generacionId,
                  hint: Text(
                    context.tr(
                      'Todas las gen.',
                      'All generations',
                    ),
                  ),
                  items: [
                    DropdownMenuItem<int?>(
                      value: null,
                      child: Text(
                        context.tr(
                          'Todas las gen.',
                          'All generations',
                        ),
                      ),
                    ),
                    ...List.generate(
                      9,
                          (index) => DropdownMenuItem<int?>(
                        value: index + 1,
                        child: Text(
                          context.tr(
                            'Generación ${index + 1}',
                            'Generation ${index + 1}',
                          ),
                        ),
                      ),
                    ),
                  ],
                  onChanged: (generacionId) {
                    ref
                        .read(filtrosCatalogoProvider.notifier)
                        .cambiarGeneracion(generacionId);
                  },
                ),

                const SizedBox(width: 16),

                // Elegir el orden.
                DropdownButton<OrdenPokemon>(
                  value: filtros.orden,
                  items: [
                    DropdownMenuItem(
                      value: OrdenPokemon.numero,
                      child: Text(
                        context.tr('Número', 'Number'),
                      ),
                    ),
                    DropdownMenuItem(
                      value: OrdenPokemon.nombre,
                      child: Text(
                        context.tr(
                          'Nombre A-Z',
                          'Name A-Z',
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: OrdenPokemon.totalBase,
                      child: Text(
                        context.tr(
                          'Total base',
                          'Base stat total',
                        ),
                      ),
                    ),
                  ],
                  onChanged: (orden) {
                    if (orden != null) {
                      ref
                          .read(filtrosCatalogoProvider.notifier)
                          .cambiarOrden(orden);
                    }
                  },
                ),

                const SizedBox(width: 8),

                // Elegir la dirección del orden.
                DropdownButton<bool>(
                  value: filtros.ascendente,
                  items: const [
                    DropdownMenuItem(
                      value: true,
                      child: Text('Asc ↑'),
                    ),
                    DropdownMenuItem(
                      value: false,
                      child: Text('Desc ↓'),
                    ),
                  ],
                  onChanged: (valor) {
                    if (valor != null) {
                      ref
                          .read(filtrosCatalogoProvider.notifier)
                          .cambiarDireccion(valor);
                    }
                  },
                ),

                const SizedBox(width: 12),

                TextButton.icon(
                  onPressed: () {
                    // Evitar que una búsqueda pendiente vuelva a aplicarse.
                    _debounce?.cancel();

                    _busquedaController.clear();

                    ref
                        .read(filtrosCatalogoProvider.notifier)
                        .limpiar();
                  },
                  icon: const Icon(Icons.refresh),
                  label: Text(
                    context.tr('Limpiar', 'Clear'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: contenido,
          ),
        ],
      ),
    );
  }
}
