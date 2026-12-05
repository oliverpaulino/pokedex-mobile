import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pokedex/features/pokemon/domain/pokemon_orden.dart';
import 'package:pokedex/features/pokemon/presentation/catalogo_filtros_provider.dart';
import 'package:pokedex/features/pokemon/presentation/pokemon_detalle_pantalla.dart';

import '../../../app/providers.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import '../domain/catalog_load.dart';
import 'catalogo_error_banner.dart';
import 'catalogo_provider.dart';

class CatalogoPantalla extends ConsumerStatefulWidget {
  const CatalogoPantalla({super.key});

  @override
  ConsumerState<CatalogoPantalla> createState() => _CatalogoPantallaState();
}

class _CatalogoPantallaState extends ConsumerState<CatalogoPantalla> {
  final TextEditingController _busquedaController = TextEditingController();

  bool _preferenciasListas = false;

  Timer? _debounce;
  void _buscarPokemon(String texto) {
    // Cancelamos la búsqueda anterior.
    _debounce?.cancel();

    // Esperamos 400 ms desde la última tecla.
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;

      ref.read(filtrosCatalogoProvider.notifier).cambiarBusqueda(texto.trim());
    });
  }

  Future<void> _abrirPokemonPorId() async {
    String texto = '';
    final formulario = GlobalKey<FormState>();

    final id = await showDialog<int>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Abrir Pokémon por ID'),
          content: Form(
            key: formulario,
            child: TextFormField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ID del Pokémon',
              ),
              onChanged: (valor) {
                texto = valor;
              },
              validator: (valor) {
                final numero = int.tryParse(valor ?? '');

                if (numero == null || numero <= 0) {
                  return 'Introduce un ID válido';
                }

                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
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
              child: const Text('Abrir'),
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
    // La sincronizacion automatica (inicio/reconexion/intervalo) la coordina
    // CatalogSyncScheduler. Aqui solo restauramos preferencias locales.
    unawaited(_restaurarPreferencias());
  }

  Future<void> _actualizarCatalogo() async {
    // Fuerza la sincronizacion; la lista sigue mostrando lo que ya hay en
    // SQLite mientras la red trabaja.
    await ref.read(catalogLoaderProvider).load();
  }

  Widget _refrescable(Widget child) {
    return RefreshIndicator(
      onRefresh: _actualizarCatalogo,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: constraints.maxHeight,
            child: child,
          ),
        ),
      ),
    );
  }

  @override
  //Esto evita que el temporizador intente actualizar una pantalla que ya no existe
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

    final hayFiltrosActivos = busqueda.isNotEmpty ||
        filtros.tipoId != null ||
        filtros.generacionId != null;
    final carga = ref.watch(catalogLoadStatusProvider);
    final load = carga.asData?.value ?? const CatalogLoadInfo();

// Solo sabemos que el catálogo se completó cuando
// existe una sincronización completa registrada.
    final catalogoIncompleto = load.lastSuccessAt == null;

    Widget contenido;

    // 1. Estado de carga
    if (estado.status == CatalogoStatus.loading) {
      contenido = const Center(
        child: CircularProgressIndicator(),
      );

      // 2. Estado vacio
    } else if (estado.status == CatalogoStatus.empty) {
      contenido = _refrescable(
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                hayFiltrosActivos
                    ? 'No hay coincidencias entre los Pokémon descargados '
                        'para esta búsqueda o estos filtros.'
                    : 'Todavía no hay Pokémon guardados',
                textAlign: TextAlign.center,
              ),
              if (!hayFiltrosActivos &&
                  load.status != CatalogLoadStatus.failed) ...[
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _actualizarCatalogo,
                  child: const Text('Reintentar'),
                ),
              ],
            ],
          ),
        ),
      );
      // 3. Estado de error
    } else if (estado.status == CatalogoStatus.error) {
      contenido = _refrescable(
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                estado.message ?? 'Ocurrió un error',
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  ref.invalidate(
                    catalogoStreamProvider(busqueda),
                  );
                },
                child: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      );

      // 4. Estado de exito
    } else {
      contenido = RefreshIndicator(
        onRefresh: _actualizarCatalogo,
        child: ListView.builder(
          key: const Key('lista_pokemon'),
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: estado.pokemons.length,
          itemBuilder: (context, index) {
            final pokemon = estado.pokemons[index];

            return Card(
              child: ListTile(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PokemonDetallePantalla(
                        pokemonId: pokemon.id,
                        pokemonLocal: pokemon,
                      ),
                    ),
                  );
                },
                leading: SizedBox(
                  width: 60,
                  height: 60,
                  child:
                      pokemon.imageUrl != null && pokemon.imageUrl!.isNotEmpty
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
            tooltip: 'Abrir Pokémon por ID',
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
                    onRetry: () => ref.read(catalogLoaderProvider).load(),
                  ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    controller: _busquedaController,
                    decoration: const InputDecoration(
                      hintText: 'Buscar por nombre o número',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                    onChanged: _buscarPokemon,
                  ),
                ),
                if (catalogoIncompleto)
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Catálogo local incompleto. '
                            'Solo se muestran los Pokémon descargados.',
                          ),
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  height: 60,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      // Elegir el tipo.
                      DropdownButton<int?>(
                        value: filtros.tipoId,
                        hint: const Text('Todos los tipos'),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todos los tipos'),
                          ),
                          ...tiposPokemon.entries.map(
                            (tipo) => DropdownMenuItem<int?>(
                              value: tipo.key,
                              child: Text(tipo.value),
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

                      // Elegir la generacion.
                      DropdownButton<int?>(
                        value: filtros.generacionId,
                        hint: const Text('Todas las gen.'),
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todas las gen.'),
                          ),
                          ...List.generate(
                            9,
                            (index) => DropdownMenuItem<int?>(
                              value: index + 1,
                              child: Text('Generación ${index + 1}'),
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
                        items: const [
                          DropdownMenuItem(
                            value: OrdenPokemon.numero,
                            child: Text('Número'),
                          ),
                          DropdownMenuItem(
                            value: OrdenPokemon.nombre,
                            child: Text('Nombre A-Z'),
                          ),
                          DropdownMenuItem(
                            value: OrdenPokemon.totalBase,
                            child: Text('Total base'),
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

                      TextButton(
                        onPressed: () {
                          ref.read(filtrosCatalogoProvider.notifier).limpiar();
                        },
                        child: TextButton.icon(
                          onPressed: () {
                            // Evitar que una busqueda pendiente vuelva a aplicarse.
                            _debounce?.cancel();

                            // Borrar el texto visible.
                            _busquedaController.clear();

                            // Limpiar filtros y guardar los valores en SQLite.
                            ref
                                .read(filtrosCatalogoProvider.notifier)
                                .limpiar();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Limpiar'),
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
