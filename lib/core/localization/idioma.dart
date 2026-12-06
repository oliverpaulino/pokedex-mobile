
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class IdiomaNotifier extends Notifier<Locale> {
  @override
  Locale build() => const Locale('es');

  void cambiarIdioma(Locale idioma) {
    if (idioma.languageCode != 'es' &&
        idioma.languageCode != 'en') {
      return;
    }

    state = idioma;
  }
}

final idiomaProvider = NotifierProvider<IdiomaNotifier, Locale>(
  IdiomaNotifier.new,
);

extension Traduccion on BuildContext {
  String tr(String espanol, String ingles) {
    return Localizations.localeOf(this).languageCode == 'en'
        ? ingles
        : espanol;
  }
}

class SelectorIdioma extends ConsumerWidget {
  const SelectorIdioma({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<Locale>(
      tooltip: context.tr('Cambiar idioma', 'Change language'),
      icon: const Icon(Icons.language),
      onSelected: (idioma) {
        ref.read(idiomaProvider.notifier).cambiarIdioma(idioma);
      },
      itemBuilder: (_) => const [
        PopupMenuItem(
          value: Locale('es'),
          child: Text('Español'),
        ),
        PopupMenuItem(
          value: Locale('en'),
          child: Text('English'),
        ),
      ],
    );
  }
}
