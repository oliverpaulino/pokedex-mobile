import 'package:connectivity_plus/connectivity_plus.dart';

import '../remote/pokemon_remote_data_source.dart';

enum ConnectionStatus {
  checking,
  online,
  offline,
  serviceUnavailable,
}

class ConnectionChecker {
  final PokemonCatalogRemoteDataSource remoteDataSource;
  final Duration timeout;

  const ConnectionChecker({
    required this.remoteDataSource,
    this.timeout = const Duration(seconds: 5),
  });

  Future<bool> hasNetwork() async {
    final results = await Connectivity().checkConnectivity();

    return results.any(
      (result) => result != ConnectivityResult.none,
    );
  }

  Future<ConnectionStatus> check() async {
    try {
      if (!await hasNetwork()) {
        return ConnectionStatus.offline;
      }

      await remoteDataSource.fetchCatalog(limit: 1, offset: 0).timeout(timeout);

      return ConnectionStatus.online;
    } catch (_) {
      return failureStatus();
    }
  }

  Future<ConnectionStatus> failureStatus() async {
    try {
      return await hasNetwork()
          ? ConnectionStatus.serviceUnavailable
          : ConnectionStatus.offline;
    } catch (_) {
      return ConnectionStatus.serviceUnavailable;
    }
  }
}
