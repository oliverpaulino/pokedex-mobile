import 'pokemon_detail.dart';

/// La UI solo lee [watchDetail]; [refreshDetail] es la operacion de
/// actualizacion por id que descarga una sola forma, sin recorrer paginas.
abstract interface class PokemonDetailRepository {
  Stream<PokemonDetail?> watchDetail(int id);

  Future<PokemonDetail?> getDetail(int id);

  /// Consulta GraphQL, valida, guarda con upsert transaccional y devuelve la
  /// entidad ya persistida. Fallos de red/timeout/GraphQL/rate limit se lanzan
  /// como fallos del dominio.
  ///
  /// Es single-flight por id: dos refrescos concurrentes del mismo Pokemon
  /// comparten una sola peticion.
  Future<PokemonDetail> refreshDetail(int id, {String lang = 'es'});

  /// Refresca solo si el detalle no existe o su ultima sincronizacion vencio.
  /// Devuelve `null` cuando los datos locales siguen vigentes.
  Future<PokemonDetail?> refreshDetailIfStale(int id, {String lang = 'es'});

  /// Ultima sincronizacion exitosa del detalle, leida de `sync_metadata`.
  Stream<DateTime?> watchLastSync(int id);
}