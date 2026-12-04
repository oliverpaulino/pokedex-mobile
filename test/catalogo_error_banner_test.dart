import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/features/pokemon/domain/catalog_load.dart';
import 'package:pokedex/features/pokemon/presentation/catalogo_error_banner.dart';

Future<void> _pumpBanner(
  WidgetTester tester, {
  required CatalogLoadInfo info,
  VoidCallback? onRetry,
}) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: CatalogoErrorBanner(
          info: info,
          onRetry: onRetry ?? () {},
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('muestra el mensaje de perdida de red', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'network',
      ),
    );

    expect(
      find.text('Sin conexión a internet. Se muestran los datos guardados.'),
      findsOneWidget,
    );
  });

  testWidgets('muestra el mensaje de timeout', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'timeout',
      ),
    );

    expect(
      find.text('La API tardó demasiado en responder. '
          'Se muestran los datos guardados.'),
      findsOneWidget,
    );
  });

  testWidgets('muestra el mensaje de respuesta parcial', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'partial_response',
      ),
    );

    expect(
      find.text('La API devolvió una respuesta incompleta. '
          'Se muestran los datos guardados.'),
      findsOneWidget,
    );
  });

  testWidgets('muestra el mensaje de rate limit', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'rate_limit',
      ),
    );

    expect(
      find.text('Demasiadas solicitudes a la API. '
          'Espera un momento y vuelve a intentar.'),
      findsOneWidget,
    );
  });

  testWidgets('muestra el mensaje de GraphQL caido', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'graphql',
      ),
    );

    expect(
      find.text('El servicio GraphQL no está disponible. '
          'Se muestran los datos guardados.'),
      findsOneWidget,
    );
  });

  testWidgets('usa un mensaje generico para un fallo desconocido',
      (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'unknown',
      ),
    );

    expect(
      find.text('No se pudo actualizar el catálogo. '
          'Se muestran los datos guardados.'),
      findsOneWidget,
    );
  });

  testWidgets('no muestra nada si la carga no fallo', (tester) async {
    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(status: CatalogLoadStatus.running),
    );

    expect(find.byType(Text), findsNothing);
  });

  testWidgets('Reintentar llama al callback', (tester) async {
    var calls = 0;

    await _pumpBanner(
      tester,
      info: const CatalogLoadInfo(
        status: CatalogLoadStatus.failed,
        lastErrorCode: 'timeout',
      ),
      onRetry: () => calls++,
    );

    await tester.tap(find.text('Reintentar'));
    await tester.pump();

    expect(calls, 1);
  });
}
