
import 'dart:async';

import 'package:flutter/foundation.dart';

import 'catalog_loader.dart';
import 'connection_checker.dart';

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

  void start() {
    if (_started || _disposed) {
      return;
    }

    _started = true;

    unawaited(_sync());

    _timer = Timer.periodic(interval, (_) {
      if (_lastConnection == ConnectionStatus.online) {
        unawaited(_sync());
      }
    });
  }

  void handleConnection(ConnectionStatus status) {
    final previous = _lastConnection;
    _lastConnection = status;

    if (status != ConnectionStatus.online || previous == status) {
      return;
    }

    unawaited(_sync());
  }

  Future<void> _sync() async {
    if (_disposed) {
      return;
    }

    try {
      await loader.load();
    } catch (error) {
      debugPrint('No se pudo comprobar el catálogo: $error');
    }
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
  }
}