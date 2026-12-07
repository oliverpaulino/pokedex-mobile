import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../data/settings_store.dart';

final settingsStoreProvider = Provider<SettingsStore>((ref) {
  return SettingsStore(
    ref.watch(appDatabaseProvider),
  );
});

final idiomaProvider = StreamProvider<Locale>((ref) {
  return ref
      .watch(settingsStoreProvider)
      .observarIdioma()
      .map((idioma) => Locale(idioma));
});

final temaProvider = StreamProvider<ThemeMode>((ref) {
  return ref.watch(settingsStoreProvider).observarTema().map((tema) {
    switch (tema) {
      case 'light':
        return ThemeMode.light;

      case 'dark':
        return ThemeMode.dark;

      default:
        return ThemeMode.system;
    }
  });
});

final colorDinamicoProvider = StreamProvider<bool>((ref) {
  return ref.watch(settingsStoreProvider).observarColorDinamico();
});
