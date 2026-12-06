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

  Future<void> _cambiarIdioma(String idioma) async {
    if (_guardando) return;

    setState(() {
      _guardando = true;
    });

    try {
      await ref
          .read(settingsStoreProvider)
          .guardarIdioma(idioma);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'No se pudo guardar el idioma.',
              'Unable to save the language.',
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

  Widget _opcionIdioma(
      String titulo,
      String codigo,
      String seleccionado,
      ) {
    final activo = codigo == seleccionado;

    return ListTile(
      title: Text(titulo),
      trailing: Icon(
        activo
            ? Icons.radio_button_checked
            : Icons.radio_button_unchecked,
        color: activo ? Colors.indigo : Colors.grey,
      ),
      onTap: _guardando || activo
          ? null
          : () => _cambiarIdioma(codigo),
    );
  }

  @override
  Widget build(BuildContext context) {
    final idioma = ref.watch(idiomaProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.tr('Configuración', 'Settings'),
        ),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: IndicadorConectividad(),
          ),
        ),
      ),
      body: SafeArea(
        child: idioma.when(
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stackTrace) => Center(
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
                  },
                  child: Text(
                    context.tr('Reintentar', 'Retry'),
                  ),
                ),
              ],
            ),
          ),
          data: (locale) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                context.tr('Preferencias', 'Preferences'),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(
                        context.tr('Idioma', 'Language'),
                      ),
                      subtitle: Text(
                        context.tr(
                          'Idioma de la aplicación',
                          'Application language',
                        ),
                      ),
                    ),
                    const Divider(),
                    _opcionIdioma(
                      'Español',
                      'es',
                      locale.languageCode,
                    ),
                    _opcionIdioma(
                      'English',
                      'en',
                      locale.languageCode,
                    ),
                    if (_guardando)
                      const LinearProgressIndicator(),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                context.tr(
                  'La preferencia se guarda automáticamente.',
                  'Your preference is saved automatically.',
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}