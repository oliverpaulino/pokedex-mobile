import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex/core/localization/idioma.dart';

import '../../../app/providers.dart';
import '../data/sync/catalogo_preferencias_store.dart';
import '../domain/pokemon_orden.dart';

// IDs de tipos utilizados por PokeAPI (se mantiene por compatibilidad).
const tiposPokemon = <int, String>{
  1: 'Normal',
  2: 'Fighting',
  3: 'Flying',
  4: 'Poison',
  5: 'Ground',
  6: 'Rock',
  7: 'Bug',
  8: 'Ghost',
  9: 'Steel',
  10: 'Fire',
  11: 'Water',
  12: 'Grass',
  13: 'Electric',
  14: 'Psychic',
  15: 'Ice',
  16: 'Dragon',
  17: 'Dark',
  18: 'Fairy',
};

// Etiquetas localizadas (español / inglés) para los filtros de tipos.
const tiposPokemonLocalizados = <int, ({String es, String en})>{
  1: (es: 'Normal', en: 'Normal'),
  2: (es: 'Lucha', en: 'Fighting'),
  3: (es: 'Volador', en: 'Flying'),
  4: (es: 'Veneno', en: 'Poison'),
  5: (es: 'Tierra', en: 'Ground'),
  6: (es: 'Roca', en: 'Rock'),
  7: (es: 'Bicho', en: 'Bug'),
  8: (es: 'Fantasma', en: 'Ghost'),
  9: (es: 'Acero', en: 'Steel'),
  10: (es: 'Fuego', en: 'Fire'),
  11: (es: 'Agua', en: 'Water'),
  12: (es: 'Planta', en: 'Grass'),
  13: (es: 'Eléctrico', en: 'Electric'),
  14: (es: 'Psíquico', en: 'Psychic'),
  15: (es: 'Hielo', en: 'Ice'),
  16: (es: 'Dragón', en: 'Dragon'),
  17: (es: 'Siniestro', en: 'Dark'),
  18: (es: 'Hada', en: 'Fairy'),
};

/// Devuelve el nombre del tipo según el idioma activo en la app.
String nombreTipoPokemon(BuildContext context, int tipoId) {
  final tipo = tiposPokemonLocalizados[tipoId];
  if (tipo == null) {
    return tiposPokemon[tipoId] ?? '';
  }
  return context.tr(tipo.es, tipo.en);
}

// Estado de las preferencias del catalogo.
class FiltrosCatalogo {
  final String busqueda;
  final int? tipoId;
  final OrdenPokemon orden;
  final bool ascendente;
  final int? generacionId;

  const FiltrosCatalogo({
    this.busqueda = '',
    this.tipoId,
    this.orden = OrdenPokemon.numero,
    this.ascendente = true,
    this.generacionId,
  });
}

class FiltrosCatalogoNotifier extends Notifier<FiltrosCatalogo> {
  Future<void>? _carga;
  Future<void> _ultimoGuardado = Future<void>.value();

  @override
  FiltrosCatalogo build() {
    return const FiltrosCatalogo();
  }

  // Restaurar las preferencias de SQLite una sola vez.
  Future<void> cargar() {
    return _carga ??= _cargarDesdeSQLite();
  }

  Future<void> _cargarDesdeSQLite() async {
    final guardadas =
    await ref.read(catalogoPreferenciasStoreProvider).cargar();

    state = FiltrosCatalogo(
      busqueda: guardadas.busqueda,
      tipoId: guardadas.tipoId,
      orden: guardadas.orden,
      ascendente: guardadas.ascendente,
      generacionId: guardadas.generacionId,
    );
  }

  void cambiarBusqueda(String busqueda) {
    _actualizar(
      FiltrosCatalogo(
        busqueda: busqueda,
        tipoId: state.tipoId,
        orden: state.orden,
        ascendente: state.ascendente,
        generacionId: state.generacionId,
      ),
    );
  }

  void cambiarTipo(int? tipoId) {
    _actualizar(
      FiltrosCatalogo(
        busqueda: state.busqueda,
        tipoId: tipoId,
        orden: state.orden,
        ascendente: state.ascendente,
        generacionId: state.generacionId,
      ),
    );
  }

  void cambiarOrden(OrdenPokemon orden) {
    _actualizar(FiltrosCatalogo(
      busqueda: state.busqueda,
      tipoId: state.tipoId,
      orden: orden,
      ascendente: orden != OrdenPokemon.totalBase,
      generacionId: state.generacionId,
    ));
  }

  void cambiarGeneracion(int? generacionId) {
    _actualizar(
      FiltrosCatalogo(
        busqueda: state.busqueda,
        tipoId: state.tipoId,
        generacionId: generacionId,
        orden: state.orden,
        ascendente: state.ascendente,
      ),
    );
  }

  void cambiarDireccion(bool ascendente) {
    _actualizar(
      FiltrosCatalogo(
        busqueda: state.busqueda,
        tipoId: state.tipoId,
        orden: state.orden,
        generacionId: state.generacionId,
        ascendente: ascendente,
      ),
    );
  }

  void limpiar() {
    // Conservamos la busqueda, como hacia el boton anterior.
    _actualizar(const FiltrosCatalogo());
  }

  // Actualizar Riverpod y guardar en SQLite.
  void _actualizar(FiltrosCatalogo nuevosFiltros) {
    state = nuevosFiltros;

    final preferencias = PreferenciasCatalogo(
      busqueda: state.busqueda,
      tipoId: state.tipoId,
      orden: state.orden,
      ascendente: state.ascendente,
      generacionId: state.generacionId,
    );

    final store = ref.read(catalogoPreferenciasStoreProvider);

    // Las escrituras se realizan en el mismo orden
    // en que el usuario cambia las preferencias.
    _ultimoGuardado = _ultimoGuardado
        .then((_) => store.guardar(preferencias))
        .catchError((Object error, StackTrace stackTrace) {
      debugPrint('Error guardando preferencias: $error');
    });
  }
}

final filtrosCatalogoProvider =
NotifierProvider<FiltrosCatalogoNotifier, FiltrosCatalogo>(
  FiltrosCatalogoNotifier.new,
);