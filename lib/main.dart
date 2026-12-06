import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:pokedex/features/favorites/presentation/favoritos_pantalla.dart';

import 'app/providers.dart';
import 'core/localization/idioma.dart';
import 'features/pokemon/presentation/catalogo_pantalla.dart';
import 'features/trivia/presentation/trivia_pantalla.dart';
import 'features/settings/presentation/settings_pantalla.dart';
import 'features/settings/presentation/settings_provider.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(catalogSyncSchedulerProvider);

    final idioma = ref.watch(idiomaProvider).asData?.value
        ?? const Locale('es');

    return MaterialApp(
      title: 'Pokédex',
      debugShowCheckedModeBanner: false,
      locale: idioma,
      supportedLocales: const [
        Locale('es'),
        Locale('en'),
      ],
      localizationsDelegates:
      GlobalMaterialLocalizations.delegates,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
        ),
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() =>
      _PantallaPrincipalState();
}


class _PantallaPrincipalState
    extends State<PantallaPrincipal> {
  int _indice = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _indice,
        children: [
          const CatalogoPantalla(),
          const FavoritosPantalla(),
          if (_indice == 2)
            const TriviaPantalla()
          else
            const SizedBox.shrink(),
          const SettingsPantalla(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (indice) {
          setState(() {
            _indice = indice;
          });
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.catching_pokemon),
            label: context.tr('Catálogo', 'Catalog'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_border),
            selectedIcon: const Icon(Icons.favorite),
            label: context.tr('Favoritos', 'Favorites'),
          ),
          const NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Trivia',
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: context.tr(
              'Configuración',
              'Settings',
            ),
          ),
        ],
      ),
    );
  }
}
