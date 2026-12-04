enum CatalogLoadStatus {
  pending,
  running,
  waitingRetry,
  success,
  failed,
}

class CatalogLoadInfo {
  final CatalogLoadStatus status;
  final DateTime? lastSuccessAt;
  final String? lastErrorCode;
  final String? lastErrorMessage;

  const CatalogLoadInfo({
    this.status = CatalogLoadStatus.pending,
    this.lastSuccessAt,
    this.lastErrorCode,
    this.lastErrorMessage,
  });

  CatalogLoadInfo copyWith({
    CatalogLoadStatus? status,
    DateTime? lastSuccessAt,
    String? lastErrorCode,
    String? lastErrorMessage,
  }) {
    return CatalogLoadInfo(
      status: status ?? this.status,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      lastErrorCode: lastErrorCode ?? this.lastErrorCode,
      lastErrorMessage: lastErrorMessage ?? this.lastErrorMessage,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CatalogLoadInfo &&
            other.status == status &&
            other.lastSuccessAt == lastSuccessAt &&
            other.lastErrorCode == lastErrorCode &&
            other.lastErrorMessage == lastErrorMessage;
  }

  @override
  int get hashCode =>
      Object.hash(status, lastSuccessAt, lastErrorCode, lastErrorMessage);

  @override
  String toString() {
    return 'CatalogLoadInfo(status: $status, lastSuccessAt: $lastSuccessAt, '
        'lastErrorCode: $lastErrorCode, lastErrorMessage: $lastErrorMessage)';
  }
}
