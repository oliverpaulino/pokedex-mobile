import 'dart:async';

import 'package:flutter/foundation.dart';

import 'catalog_loader.dart';
import 'connection_checker.dart';

/// Dispara la sincronizacion del catalogo en los momentos permitidos:
/// inicio de la app, reconexion y chequeo periodico.
///
/// El pull-to-refresh y el boton usan `CatalogLoader.load()` directamente
/// (siempre fuerza). Este scheduler usa `loadIfStale()` para no repetir
/// operaciones sobre el mismo recurso.
class CatalogSyncScheduler {
  final CatalogLoader loader;
  final Duration interval;

  Timer? _timer;
  ConnectionStatus? _lastConnection;
  bool _started = false;
  bool _disposed = false;

  CatalogSyncScheduler({
    required this.loader,
    this.interval = const Duration(minutes: 15),
  });

  /// Arranca el chequeo periodico y hace una primera comprobacion al inicio.
  void start() {
    if (_started || _disposed) {
      return;
    }
    _started = true;

    unawaited(_syncIfStale());

    _timer = Timer.periodic(interval, (_) {
      unawaited(_syncIfStale());
    });
  }

  /// Se llama con cada cambio del health check. Solo actua al pasar a online.
  void handleConnection(ConnectionStatus status) {
    final previous = _lastConnection;
    _lastConnection = status;

    if (status != ConnectionStatus.online || previous == status) {
      return;
    }

    unawaited(_syncIfStale());
  }

  Future<void> _syncIfStale() async {
    if (_disposed) {
      return;
    }

    try {
      await loader.loadIfStale();
    } catch (error) {
      // El loader ya persiste los fallos de red; esto cubre errores locales.
      debugPrint('No se pudo comprobar la vigencia: $error');
    }
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
  }
}
