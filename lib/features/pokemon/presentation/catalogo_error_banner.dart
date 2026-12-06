import 'package:flutter/material.dart';

import '../../../core/localization/idioma.dart';
import '../domain/catalog_load.dart';

String mensajeErrorCatalogo(
    String? code, {
      String idioma = 'es',
    }) {
  String tr(String es, String en) {
    return idioma == 'en' ? en : es;
  }

  switch (code) {
    case 'network':
      return tr(
        'Sin conexión a internet. Se muestran los datos guardados.',
        'No internet connection. Showing saved data.',
      );

    case 'timeout':
      return tr(
        'La API tardó demasiado en responder. '
            'Se muestran los datos guardados.',
        'The API took too long to respond. '
            'Showing saved data.',
      );

    case 'partial_response':
      return tr(
        'La API devolvió una respuesta incompleta. '
            'Se muestran los datos guardados.',
        'The API returned an incomplete response. '
            'Showing saved data.',
      );

    case 'rate_limit':
      return tr(
        'Demasiadas solicitudes a la API. '
            'Espera un momento y vuelve a intentar.',
        'Too many API requests. '
            'Wait a moment and try again.',
      );

    case 'graphql':
      return tr(
        'El servicio GraphQL no está disponible. '
            'Se muestran los datos guardados.',
        'The GraphQL service is unavailable. '
            'Showing saved data.',
      );

    case 'interrupted':
      return tr(
        'La sincronización fue interrumpida.',
        'Synchronization was interrupted.',
      );

    case 'validation':
      return tr(
        'Los datos recibidos no son válidos.',
        'The received data is invalid.',
      );

    case 'database':
      return tr(
        'No se pudieron guardar los datos.',
        'Unable to save data.',
      );

    default:
      return tr(
        'No se pudo actualizar el catálogo. '
            'Se muestran los datos guardados.',
        'Unable to update the catalog. '
            'Showing saved data.',
      );
  }
}

IconData _iconoError(String? code) {
  switch (code) {
    case 'network':
      return Icons.wifi_off;
    case 'timeout':
      return Icons.timer_off_outlined;
    case 'partial_response':
      return Icons.incomplete_circle;
    case 'rate_limit':
      return Icons.hourglass_bottom;
    case 'graphql':
      return Icons.cloud_off;
    default:
      return Icons.error_outline;
  }
}

class CatalogoErrorBanner extends StatelessWidget {
  final CatalogLoadInfo info;
  final VoidCallback onRetry;

  const CatalogoErrorBanner({
    super.key,
    required this.info,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (info.status != CatalogLoadStatus.failed) {
      return const SizedBox.shrink();
    }

    final colors = Theme.of(context).colorScheme;

    final mensaje = mensajeErrorCatalogo(
      info.lastErrorCode,
      idioma: Localizations.localeOf(context).languageCode,
    );

    return Semantics(
      liveRegion: true,
      label: mensaje,
      child: Container(
        width: double.infinity,
        color: colors.errorContainer,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Row(
          children: [
            Icon(
              _iconoError(info.lastErrorCode),
              size: 20,
              color: colors.onErrorContainer,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                mensaje,
                style: TextStyle(
                  color: colors.onErrorContainer,
                ),
              ),
            ),
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(
                foregroundColor: colors.onErrorContainer,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                minimumSize: const Size(0, 32),
                tapTargetSize:
                MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                context.tr('Reintentar', 'Retry'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}