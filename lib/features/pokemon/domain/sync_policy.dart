/// Politica de vigencia de los datos sincronizados.
///
/// Un recurso se considera desactualizado cuando:
/// - nunca tuvo una sincronizacion exitosa, o
/// - la ultima sincronizacion exitosa supero su TTL, o
/// - la ultima sincronizacion fallo.
///
/// La UI nunca espera a la red: estas politicas solo deciden si vale la pena
/// lanzar una actualizacion en segundo plano.
class SyncPolicy {
  final Duration catalogTtl;
  final Duration detailTtl;

  const SyncPolicy({
    this.catalogTtl = const Duration(hours: 24),
    this.detailTtl = const Duration(hours: 24),
  });

  /// Politica por defecto de la aplicacion.
  static const standard = SyncPolicy();

  /// El catalogo cambia poco; se refresca una vez al dia o al recuperar red
  /// si la ultima carga fallo o quedo incompleta.
  bool isCatalogStale(DateTime? lastSuccessAt, {DateTime? now}) {
    return _isStale(lastSuccessAt, catalogTtl, now);
  }

  /// El detalle se refresca al abrirlo solo si no hay datos o ya vencieron.
  bool isDetailStale(DateTime? lastSuccessAt, {DateTime? now}) {
    return _isStale(lastSuccessAt, detailTtl, now);
  }

  bool _isStale(
    DateTime? lastSuccessAt,
    Duration ttl,
    DateTime? now,
  ) {
    if (lastSuccessAt == null) {
      return true;
    }

    final reference = now ?? DateTime.now();
    final age = reference.difference(lastSuccessAt);
    return age >= ttl;
  }
}
