import '../../../core/database/app_database.dart';

class SettingsStore {
  final AppDatabase db;

  const SettingsStore(this.db);

  static const _claveIdioma = 'app_language';
  static const _claveTema = 'app_theme';
  static const _claveColorDinamico = 'app_dynamic_color';

  Stream<String?> _observarPreferencia(String clave) {
    final consulta = db.select(db.appSettings)
      ..where((tabla) => tabla.key.equals(clave));

    return consulta.watchSingleOrNull().map(
          (fila) => fila?.value,
        );
  }

  Future<void> _guardarPreferencia(
    String clave,
    String valor,
  ) async {
    await db.into(db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            key: clave,
            value: valor,
          ),
        );
  }

  // Idioma

  Stream<String> observarIdioma() {
    return _observarPreferencia(_claveIdioma).map(
      (valor) => valor == 'en' ? 'en' : 'es',
    );
  }

  Future<void> guardarIdioma(String idioma) async {
    if (idioma != 'es' && idioma != 'en') {
      throw ArgumentError('Idioma no soportado');
    }

    await _guardarPreferencia(_claveIdioma, idioma);
  }

  // Tema

  Stream<String> observarTema() {
    return _observarPreferencia(_claveTema).map(
      (valor) {
        if (valor == 'light' || valor == 'dark') {
          return valor!;
        }

        return 'system';
      },
    );
  }

  Future<void> guardarTema(String tema) async {
    if (!['light', 'dark', 'system'].contains(tema)) {
      throw ArgumentError('Tema no soportado');
    }

    await _guardarPreferencia(_claveTema, tema);
  }

  // Color dinámico

  Stream<bool> observarColorDinamico() {
    return _observarPreferencia(
      _claveColorDinamico,
    ).map((valor) => valor != 'false');
  }

  Future<void> guardarColorDinamico(bool activo) async {
    await _guardarPreferencia(
      _claveColorDinamico,
      activo.toString(),
    );
  }
}
