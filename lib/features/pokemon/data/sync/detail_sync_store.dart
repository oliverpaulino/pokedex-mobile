import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' hide Pokemon, PokemonType;

const String detailSyncResourcePrefix = 'pokemon_detail';

String detailSyncResourceKey(int id) => '$detailSyncResourcePrefix:$id';

/// Estado de sincronizacion de un detalle concreto.
class DetailSyncInfo {
  final String status;
  final DateTime? lastSuccessAt;
  final String? lastErrorCode;
  final String? lastErrorMessage;

  const DetailSyncInfo({
    this.status = 'pending',
    this.lastSuccessAt,
    this.lastErrorCode,
    this.lastErrorMessage,
  });

  bool get isFailed => status == 'failed';

  bool get isRunning => status == 'running';
}

/// Persiste la ultima sincronizacion por id de Pokemon en `sync_metadata`.
/// La clave es `pokemon_detail:<id>`, independiente del catalogo.
class DetailSyncStore {
  final AppDatabase db;

  const DetailSyncStore(this.db);

  Future<DetailSyncInfo> read(int id) async {
    final row = await _query(id).getSingleOrNull();
    return _fromRow(row);
  }

  Stream<DetailSyncInfo> watch(int id) {
    return _query(id).watchSingleOrNull().map(_fromRow);
  }

  Future<DateTime?> lastSuccessAt(int id) async {
    return (await read(id)).lastSuccessAt;
  }

  Future<void> markRunning(int id) {
    return _write(id, status: 'running');
  }

  Future<void> markSuccess(int id, DateTime now) {
    return _write(
      id,
      status: 'success',
      lastSuccessAt: Value<DateTime?>(now),
      lastErrorCode: const Value<String?>(null),
      lastErrorMessage: const Value<String?>(null),
    );
  }

  Future<void> markFailed(
    int id, {
    required String errorCode,
    required String errorMessage,
  }) {
    return _write(
      id,
      status: 'failed',
      lastErrorCode: Value<String?>(errorCode),
      lastErrorMessage: Value<String?>(errorMessage),
    );
  }

  SimpleSelectStatement<$SyncMetadataTable, SyncMetadataData> _query(int id) {
    return db.select(db.syncMetadata)
      ..where(
        (table) => table.resourceKey.equals(detailSyncResourceKey(id)),
      );
  }

  Future<void> _write(
    int id, {
    required String status,
    Value<DateTime?> lastSuccessAt = const Value.absent(),
    Value<String?> lastErrorCode = const Value.absent(),
    Value<String?> lastErrorMessage = const Value.absent(),
  }) {
    return db.into(db.syncMetadata).insertOnConflictUpdate(
          SyncMetadataCompanion.insert(
            resourceKey: detailSyncResourceKey(id),
            status: Value(status),
            lastSuccessAt: lastSuccessAt,
            lastErrorCode: lastErrorCode,
            lastErrorMessage: lastErrorMessage,
          ),
        );
  }

  DetailSyncInfo _fromRow(SyncMetadataData? row) {
    if (row == null) {
      return const DetailSyncInfo();
    }

    return DetailSyncInfo(
      status: row.status,
      lastSuccessAt: row.lastSuccessAt,
      lastErrorCode: row.lastErrorCode,
      lastErrorMessage: row.lastErrorMessage,
    );
  }
}
