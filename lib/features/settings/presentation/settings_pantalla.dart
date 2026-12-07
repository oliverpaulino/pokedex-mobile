import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/idioma.dart';
import '../../../core/widgets/indicador_conectividad.dart';
import 'settings_provider.dart';

class SettingsPantalla extends ConsumerStatefulWidget {
  const SettingsPantalla({super.key});

  @override
  ConsumerState<SettingsPantalla> createState() =>
      _SettingsPantallaState();
}

class _SettingsPantallaState
    extends ConsumerState<SettingsPantalla> {
  bool _guardando = false;

  Future<void> _guardar(
    Future<void> Function() operacion,
  ) async {
    if (_guardando) return;

    setState(() {
      _guardando = true;
    });

    try {
      await operacion();
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'No se pudo guardar la preferencia.',
              'Unable to save the preference.',
            ),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  Widget _opcion(
    String titulo,
    bool activo,
    VoidCallback onTap, {
    IconData? icono,
  }) {
    final colores = Theme.of(context).colorScheme;

    return ListTile(
      selected: activo,
      leading: icono == null ? null : Icon(icono),
      title: Text(titulo),
      trailing: Icon(
        activo
            ? Icons.radio_button_checked
            : Icons.radio_button_unchecked,
        color: activo ? colores.primary : colores.onSurfaceVariant,
      ),
      onTap: _guardando || activo
          ? null
          : onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final idioma = ref.watch(idiomaProvider);
    final tema = ref.watch(temaProvider);
    final colorDinamico = ref.watch(colorDinamicoProvider);

    final store = ref.read(settingsStoreProvider);

    final cargando =
        idioma.isLoading || tema.isLoading || colorDinamico.isLoading;

    final error = idioma.hasError || tema.hasError || colorDinamico.hasError;

    final locale = idioma.asData?.value ?? const Locale('es');

    final modoTema = tema.asData?.value ?? ThemeMode.system;

    final dinamico = colorDinamico.asData?.value ?? true;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('Configuración', 'Settings'),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            MediaQuery.textScalerOf(context).scale(76),
          ),
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: IndicadorConectividad(),
          ),
        ),
      ),
      body: SafeArea(
        child: error
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.tr(
                        'No se pudo cargar la configuración.',
                        'Unable to load settings.',
                      ),
                    ),
                    FilledButton(
                      onPressed: () {
                        ref.invalidate(idiomaProvider);
                        ref.invalidate(temaProvider);
                        ref.invalidate(colorDinamicoProvider);
                      },
                      child: Text(
                        context.tr('Reintentar', 'Retry'),
                      ),
                    ),
                  ],
                ),
              )
            : cargando
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        context.tr(
                          'Preferencias',
                          'Preferences',
                        ),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),

                      const SizedBox(height: 12),

                      // Idioma

                      Card(
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(
                                Icons.language,
                              ),
                              title: Text(
                                context.tr(
                                  'Idioma',
                                  'Language',
                                ),
                              ),
                              subtitle: Text(
                                context.tr(
                                  'Idioma de la aplicación',
                                  'Application language',
                                ),
                              ),
                            ),
                            const Divider(),
                            _opcion(
                              'Español',
                              locale.languageCode == 'es',
                              () => _guardar(
                                () => store.guardarIdioma('es'),
                              ),
                            ),
                            _opcion(
                              'English',
                              locale.languageCode == 'en',
                              () => _guardar(
                                () => store.guardarIdioma('en'),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        context.tr(
                          'Apariencia',
                          'Appearance',
                        ),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),

                      const SizedBox(height: 12),

                      // Tema

                      Card(
                        child: Column(
                          children: [
                            ListTile(
                              leading: const Icon(
                                Icons.palette_outlined,
                              ),
                              title: Text(
                                context.tr('Tema', 'Theme'),
                              ),
                              subtitle: Text(
                                context.tr(
                                  'Apariencia de la aplicación',
                                  'Application appearance',
                                ),
                              ),
                            ),
                            const Divider(),
                            _opcion(
                              context.tr(
                                'Predeterminado del sistema',
                                'System default',
                              ),
                              modoTema == ThemeMode.system,
                              () => _guardar(
                                () => store.guardarTema('system'),
                              ),
                              icono: Icons.settings_brightness,
                            ),
                            _opcion(
                              context.tr('Claro', 'Light'),
                              modoTema == ThemeMode.light,
                              () => _guardar(
                                () => store.guardarTema('light'),
                              ),
                              icono: Icons.light_mode_outlined,
                            ),
                            _opcion(
                              context.tr('Oscuro', 'Dark'),
                              modoTema == ThemeMode.dark,
                              () => _guardar(
                                () => store.guardarTema('dark'),
                              ),
                              icono: Icons.dark_mode_outlined,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Color dinámico

                      Card(
                        child: SwitchListTile(
                          secondary: const Icon(
                            Icons.color_lens_outlined,
                          ),
                          title: Text(
                            context.tr(
                              'Color dinámico',
                              'Dynamic color',
                            ),
                          ),
                          subtitle: Text(
                            context.tr(
                              'Usar los colores del dispositivo '
                                  'cuando estén disponibles.',
                              'Use device colors when available.',
                            ),
                          ),
                          value: dinamico,
                          onChanged: _guardando
                              ? null
                              : (valor) => _guardar(
                                    () => store.guardarColorDinamico(
                                      valor,
                                    ),
                                  ),
                        ),
                      ),

                      if (_guardando) const LinearProgressIndicator(),

                      const SizedBox(height: 16),

                      Text(
                        context.tr(
                          'Las preferencias se guardan automáticamente.',
                          'Preferences are saved automatically.',
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
      ),
    );
  }
}
