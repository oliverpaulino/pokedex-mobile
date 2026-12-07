
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../features/pokemon/data/sync/connection_checker.dart';
import '../../features/pokemon/domain/catalog_load.dart';
import '../localization/idioma.dart';
import '../network/network_config.dart';

class IndicadorConectividad extends ConsumerWidget {
  const IndicadorConectividad({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colores = Theme.of(context).colorScheme;
    final colorTexto =
        AppBarTheme.of(context).foregroundColor ?? colores.onPrimary;

    final connection = ref.watch(connectionStatusProvider);
    final loadAsync = ref.watch(catalogLoadStatusProvider);
    final simulateOutage = ref.watch(graphqlUnavailabilityProvider);

    final load = loadAsync.asData?.value ?? const CatalogLoadInfo();

    final isSyncing = ref.watch(syncActivityProvider) > 0;

    final presentation = _presentation(
      context,
      connection,
      isSyncing,
    );

    final lastSyncText = _formatLastSync(
      context,
      load.lastSuccessAt,
    );

    final retrySuffix = load.status == CatalogLoadStatus.waitingRetry
        ? context.tr(
      ' · esperando reintento',
      ' · waiting to retry',
    )
        : '';

    final lastSyncLabel = context.tr(
      'Última sync',
      'Last sync',
    );

    final showProgress = isSyncing &&
        (connection == ConnectionStatus.online ||
            connection == ConnectionStatus.checking);

    return Semantics(
      label: '${presentation.label}. SQLite. '
          '$lastSyncLabel: '
          '${lastSyncText ?? context.tr('sin datos', 'no data')}.'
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
                color: colorTexto,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      presentation.label,
                      style: TextStyle(
                        color: colorTexto,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'SQLite · $lastSyncLabel: '
                          '${lastSyncText ?? '--/--/---- --:--'}'
                          '$retrySuffix',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: colorTexto,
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
                    foregroundColor: colorTexto,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    minimumSize: const Size(48, 48),
                    tapTargetSize:
                    MaterialTapTargetSize.padded,
                  ),
                  child: Text(
                    context.tr('Reintentar', 'Retry'),
                  ),
                ),
              if (kDebugMode)
                IconButton(
                  tooltip: simulateOutage
                      ? context.tr(
                    'Desactivar simulación de caída de API',
                    'Disable API outage simulation',
                  )
                      : context.tr(
                    'Simular caída de API',
                    'Simulate API outage',
                  ),
                  isSelected: simulateOutage,
                  icon: const Icon(Icons.bug_report_outlined),
                  selectedIcon: const Icon(Icons.bug_report),
                  style: IconButton.styleFrom(
                    foregroundColor: colorTexto,
                  ),
                  onPressed: () {
                    ref
                        .read(
                      graphqlUnavailabilityProvider.notifier,
                    )
                        .toggle();
                  },
                ),
            ],
          ),
          const SizedBox(height: 2),
          SizedBox(
            height: 3,
            child: showProgress
                ? LinearProgressIndicator(
              minHeight: 3,
              color: colorTexto,
              backgroundColor: colorTexto.withValues(alpha: 0.24),
            )
                : null,
          ),
        ],
      ),
    );
  }

  _IndicatorPresentation _presentation(
      BuildContext context,
      ConnectionStatus connection,
      bool isSyncing,
      ) {
    if (isSyncing &&
        (connection == ConnectionStatus.online ||
            connection == ConnectionStatus.checking)) {
      return _IndicatorPresentation(
        label: context.tr('Sincronizando', 'Syncing'),
        icon: Icons.sync,
      );
    }

    switch (connection) {
      case ConnectionStatus.online:
        return _IndicatorPresentation(
          label: context.tr('Conectado', 'Online'),
          icon: Icons.cloud_done,
        );

      case ConnectionStatus.offline:
        return _IndicatorPresentation(
          label: context.tr('Desconectado', 'Offline'),
          icon: Icons.cloud_off,
        );

      case ConnectionStatus.serviceUnavailable:
        return _IndicatorPresentation(
          label: context.tr(
            'Servicio no disponible',
            'Service unavailable',
          ),
          icon: Icons.error_outline,
        );

      case ConnectionStatus.checking:
        return _IndicatorPresentation(
          label: context.tr(
            'Verificando conexión',
            'Checking connection',
          ),
          icon: Icons.hourglass_top,
        );
    }
  }

  String? _formatLastSync(
      BuildContext context,
      DateTime? value,
      ) {
    if (value == null) return null;

    final local = value.toLocal();
    final localization = MaterialLocalizations.of(context);

    final fecha = localization.formatShortDate(local);

    final hora = localization.formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: true,
    );

    return '$fecha $hora';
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
