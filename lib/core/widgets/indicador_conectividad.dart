import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../features/pokemon/data/sync/connection_checker.dart';
import '../../features/pokemon/domain/catalog_load.dart';
import '../network/network_config.dart';

class IndicadorConectividad extends ConsumerWidget {
  const IndicadorConectividad({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connection = ref.watch(connectionStatusProvider);
    final loadAsync = ref.watch(catalogLoadStatusProvider);
    final simulateOutage = ref.watch(graphqlUnavailabilityProvider);

    final load = loadAsync.asData?.value ?? const CatalogLoadInfo();

    // Contempla tanto el catálogo como los detalles individuales.
    final isSyncing = ref.watch(syncActivityProvider) > 0;

    final presentation = _presentation(connection, isSyncing);
    final lastSyncText = _formatLastSync(load.lastSuccessAt);

    final retrySuffix = load.status == CatalogLoadStatus.waitingRetry
        ? ' · esperando reintento'
        : '';

    final showProgress = isSyncing &&
        (connection == ConnectionStatus.online ||
            connection == ConnectionStatus.checking);

    return Semantics(
      label: '${presentation.label}. SQLite. '
          'Última sincronización: ${lastSyncText ?? 'sin datos'}.'
          '$retrySuffix',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                presentation.icon,
                size: 18,
                color: Colors.white,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      presentation.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'SQLite · Última sync: '
                          '${lastSyncText ?? '--/--/---- --:--'}$retrySuffix',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              if (load.status == CatalogLoadStatus.failed)
                TextButton(
                  onPressed: () {
                    ref.read(catalogLoaderProvider).load();
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Reintentar'),
                ),
              if (kDebugMode)
                IconButton(
                  tooltip: simulateOutage
                      ? 'Desactivar simulación de caída de API'
                      : 'Simular caída de API',
                  isSelected: simulateOutage,
                  icon: const Icon(Icons.bug_report_outlined),
                  selectedIcon: const Icon(Icons.bug_report),
                  color: simulateOutage ? Colors.amber : Colors.white,
                  onPressed: () {
                    ref.read(graphqlUnavailabilityProvider.notifier).toggle();
                  },
                ),
            ],
          ),

          // Reservar el mismo espacio para evitar saltos visuales.
          const SizedBox(height: 2),
          SizedBox(
            height: 3,
            child: showProgress
                ? const LinearProgressIndicator(
              minHeight: 3,
              color: Colors.white,
              backgroundColor: Colors.white24,
            )
                : null,
          ),
        ],
      ),
    );
  }

  _IndicatorPresentation _presentation(
      ConnectionStatus connection,
      bool isSyncing,
      ) {
    // Una sincronización activa no debe ocultar un fallo de conectividad.
    if (isSyncing &&
        (connection == ConnectionStatus.online ||
            connection == ConnectionStatus.checking)) {
      return const _IndicatorPresentation(
        label: 'Sincronizando',
        icon: Icons.sync,
      );
    }

    switch (connection) {
      case ConnectionStatus.online:
        return const _IndicatorPresentation(
          label: 'Online',
          icon: Icons.cloud_done,
        );
      case ConnectionStatus.offline:
        return const _IndicatorPresentation(
          label: 'Offline',
          icon: Icons.cloud_off,
        );
      case ConnectionStatus.serviceUnavailable:
        return const _IndicatorPresentation(
          label: 'Servicio no disponible',
          icon: Icons.error_outline,
        );
      case ConnectionStatus.checking:
        return const _IndicatorPresentation(
          label: 'Verificando conexión',
          icon: Icons.hourglass_top,
        );
    }
  }

  String? _formatLastSync(DateTime? value) {
    if (value == null) return null;
    final local = value.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');

    return '${two(local.day)}/${two(local.month)}/${local.year} '
        '${two(local.hour)}:${two(local.minute)}';
  }
}

class _IndicatorPresentation {
  final String label;
  final IconData icon;

  const _IndicatorPresentation({
    required this.label,
    required this.icon,
  });
}
