import '../../../core/database/app_database.dart';

class SettingsStore {
  final AppDatabase db;

  const SettingsStore(this.db);

  static const _claveIdioma = 'app_language';

  Stream<String> observarIdioma() {
    final consulta = db.select(db.appSettings)
      ..where((tabla) => tabla.key.equals(_claveIdioma));

    return consulta.watchSingleOrNull().map((fila) {
      return fila?.value == 'en' ? 'en' : 'es';
    });
  }

  Future<void> guardarIdioma(String idioma) async {
    if (idioma != 'es' && idioma != 'en') {
      throw ArgumentError('Idioma no soportado');
    }

    await db.into(db.appSettings).insertOnConflictUpdate(
      AppSettingsCompanion.insert(
        key: _claveIdioma,
        value: idioma,
      ),
    );
  }
}