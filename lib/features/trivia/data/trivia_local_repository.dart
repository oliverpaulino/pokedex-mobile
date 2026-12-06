
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../../../core/database/app_database.dart';
import '../domain/trivia.dart';

class TriviaLocalRepository implements TriviaRepository {
  final AppDatabase db;
  final BaseCacheManager cache;

  TriviaLocalRepository(
      this.db, {
        BaseCacheManager? cache,
      }) : cache = cache ?? DefaultCacheManager();

  @override
  Future<List<PreguntaTrivia>> preparar({
    required bool permitirDescarga,
  }) async {
    final pokemons = (await db.select(db.pokemons).get())
        .where(
          (pokemon) =>
      pokemon.isDefault &&
          pokemon.name.trim().isNotEmpty,
    )
        .toList()
      ..shuffle();

    final preguntas = <PreguntaTrivia>[];
    final pendientes = <Pokemon>[];

    for (final pokemon in pokemons) {
      final imagen = await _buscarImagenLocal(pokemon);

      if (imagen != null) {
        preguntas.add(_crearPregunta(pokemon, imagen));
      } else {
        pendientes.add(pokemon);
      }

      if (preguntas.length == PartidaTrivia.cantidadPreguntas) {
        return preguntas;
      }
    }

    if (!permitirDescarga ||
        pokemons.length < PartidaTrivia.cantidadPreguntas ||
        !(await _hayRed())) {
      return preguntas;
    }

    var intentos = 0;

    for (final pokemon in pendientes) {
      for (final url in _urls(pokemon)) {
        if (intentos >= 10) return preguntas;

        intentos++;

        try {
          final archivo = await cache.getSingleFile(url).timeout(
            const Duration(seconds: 5),
          );

          final imagen = await _leerImagen(File(archivo.path));

          if (imagen != null) {
            preguntas.add(_crearPregunta(pokemon, imagen));
            break;
          }
        } catch (_) {
          continue;
        }
      }

      if (preguntas.length == PartidaTrivia.cantidadPreguntas) {
        break;
      }
    }

    return preguntas;
  }

  Future<bool> _hayRed() async {
    try {
      final conexiones = await Connectivity().checkConnectivity();

      return conexiones.any(
            (conexion) => conexion != ConnectivityResult.none,
      );
    } catch (_) {
      return false;
    }
  }

  PreguntaTrivia _crearPregunta(
      Pokemon pokemon,
      Uint8List imagen,
      ) {
    return PreguntaTrivia(
      pokemonId: pokemon.id,
      nombre: pokemon.name,
      imagen: imagen,
    );
  }

  List<String> _urls(Pokemon pokemon) {
    return {
      pokemon.imageUrl,
      pokemon.spriteUrl,
    }.whereType<String>().where((url) => url.isNotEmpty).toList();
  }

  Future<Uint8List?> _buscarImagenLocal(Pokemon pokemon) async {
    final rutas = [
      pokemon.artworkLocalPath,
      pokemon.spriteLocalPath,
    ];

    for (final ruta in rutas) {
      if (ruta == null || ruta.isEmpty) continue;

      final imagen = await _leerImagen(File(ruta));

      if (imagen != null) return imagen;
    }

    for (final url in _urls(pokemon)) {
      try {
        final info = await cache.getFileFromCache(url);

        if (info == null) continue;

        final imagen = await _leerImagen(File(info.file.path));

        if (imagen != null) return imagen;
      } catch (_) {
        continue;
      }
    }

    return null;
  }

  Future<Uint8List?> _leerImagen(File archivo) async {
    try {
      if (!await archivo.exists()) return null;

      if (await archivo.length() > 2 * 1024 * 1024) {
        return null;
      }

      final bytes = await archivo.readAsBytes();

      if (bytes.isEmpty) return null;

      // Comprobar que la imagen puede decodificarse.
      final codec = await ui.instantiateImageCodec(
        bytes,
        targetWidth: 256,
        allowUpscaling: false,
      );

      try {
        final frame = await codec.getNextFrame();
        frame.image.dispose();
      } finally {
        codec.dispose();
      }

      return bytes;
    } catch (_) {
      return null;
    }
  }
}
