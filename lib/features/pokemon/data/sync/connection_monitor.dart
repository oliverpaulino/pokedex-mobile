
import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/network_config.dart';
import '../remote/pokemon_remote_data_source_provider.dart';
import 'connection_checker.dart';

class ConnectionMonitor extends Notifier<ConnectionStatus> {
  late ConnectionChecker _checker;

  int _revision = 0;
  bool _disposed = false;

  @override
  ConnectionStatus build() {
    _disposed = false;

    _checker = ConnectionChecker(
      remoteDataSource: ref.watch(
        pokemonRemoteDataSourceProvider,
      ),
    );

    ref.listen(graphqlUnavailabilityProvider, (previous, next) {
      unawaited(check());
    });

    final subscription = Connectivity().onConnectivityChanged.listen((results) {
      final hasNetwork = results.any(
            (result) => result != ConnectivityResult.none,
      );

      if (!hasNetwork) {
        _revision++;
        state = ConnectionStatus.offline;
      } else {
        unawaited(check());
      }
    });

    final timer = Timer.periodic(
      const Duration(seconds: 30),
          (_) => unawaited(check()),
    );

    ref.onDispose(() {
      _disposed = true;
      _revision++;
      timer.cancel();
      unawaited(subscription.cancel());
    });

    unawaited(Future<void>.microtask(check));

    return ConnectionStatus.checking;
  }

  Future<void> check() async {
    if (_disposed) return;

    final revision = ++_revision;

    final result = await _checker.check();

    if (_disposed || revision != _revision) return;

    if (result != ConnectionStatus.online || state == ConnectionStatus.online) {
      state = result;
      return;
    }

    // Confirmar la recuperación antes de mostrar Online.
    await Future<void>.delayed(
      const Duration(seconds: 2),
    );

    if (_disposed || revision != _revision) return;

    final confirmed = await _checker.check();

    if (_disposed || revision != _revision) return;

    state = confirmed;
  }

  void reportFailure() {
    if (_disposed) return;

    final revision = ++_revision;

    if (state != ConnectionStatus.offline) {
      state = ConnectionStatus.serviceUnavailable;
    }

    unawaited(_classifyFailure(revision));
  }

  Future<void> _classifyFailure(int revision) async {
    final result = await _checker.failureStatus();

    if (_disposed || revision != _revision) return;

    state = result;
  }
}
