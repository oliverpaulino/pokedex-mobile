import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' hide Pokemon, PokemonType;
import '../../domain/catalog_load.dart';

const String catalogLoadResourceKey = 'pokemon_catalog';

class CatalogLoadStore {
  final AppDatabase db;

  const CatalogLoadStore(this.db);

  Future<CatalogLoadInfo> read() async {
    final row = await _query().getSingleOrNull();
    return _fromRow(row);
  }

  Stream<CatalogLoadInfo> watch() {
    return _query().watchSingleOrNull().map(_fromRow);
  }

  Future<void> markRunning() {
    return _write(status: CatalogLoadStatus.running);
  }

  Future<void> markWaitingRetry({
    required String errorCode,
    required String errorMessage,
  }) {
    return _write(
      status: CatalogLoadStatus.waitingRetry,
      lastErrorCode: Value<String?>(errorCode),
      lastErrorMessage: Value<String?>(errorMessage),
    );
  }

  Future<void> markSuccess(DateTime now) {
    return _write(
      status: CatalogLoadStatus.success,
      lastSuccessAt: now,
      lastErrorCode: const Value<String?>(null),
      lastErrorMessage: const Value<String?>(null),
    );
  }

  Future<void> markFailed({
    required String errorCode,
    required String errorMessage,
  }) {
    return _write(
      status: CatalogLoadStatus.failed,
      lastErrorCode: Value<String?>(errorCode),
      lastErrorMessage: Value<String?>(errorMessage),
    );
  }

  SimpleSelectStatement<$SyncMetadataTable, SyncMetadataData> _query() {
    return db.select(db.syncMetadata)
      ..where((table) => table.resourceKey.equals(catalogLoadResourceKey));
  }

  Future<void> _write({
    required CatalogLoadStatus status,
    DateTime? lastSuccessAt,
    Value<String?> lastErrorCode = const Value.absent(),
    Value<String?> lastErrorMessage = const Value.absent(),
  }) {
    return db.into(db.syncMetadata).insertOnConflictUpdate(
          SyncMetadataCompanion.insert(
            resourceKey: catalogLoadResourceKey,
            status: Value(status.name),
            lastSuccessAt: lastSuccessAt == null
                ? const Value.absent()
                : Value(lastSuccessAt),
            lastErrorCode: lastErrorCode,
            lastErrorMessage: lastErrorMessage,
          ),
        );
  }

  CatalogLoadInfo _fromRow(SyncMetadataData? row) {
    if (row == null) {
      return const CatalogLoadInfo();
    }

    final status = CatalogLoadStatus.values.firstWhere(
      (value) => value.name == row.status,
      orElse: () => CatalogLoadStatus.pending,
    );

    return CatalogLoadInfo(
      status: status,
      lastSuccessAt: row.lastSuccessAt,
      lastErrorCode: row.lastErrorCode,
      lastErrorMessage: row.lastErrorMessage,
    );
  }
}
