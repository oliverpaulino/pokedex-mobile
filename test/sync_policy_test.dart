import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/features/pokemon/domain/sync_policy.dart';

void main() {
  const policy = SyncPolicy();
  final now = DateTime(2026, 12, 3, 12);

  test('sin sincronizacion previa el recurso esta desactualizado', () {
    expect(policy.isCatalogStale(null, now: now), isTrue);
    expect(policy.isDetailStale(null, now: now), isTrue);
  });

  test('dentro del TTL el dato esta vigente', () {
    final last = now.subtract(const Duration(hours: 23));

    expect(policy.isCatalogStale(last, now: now), isFalse);
    expect(policy.isDetailStale(last, now: now), isFalse);
  });

  test('al superar el TTL el dato esta desactualizado', () {
    final last = now.subtract(const Duration(hours: 25));

    expect(policy.isCatalogStale(last, now: now), isTrue);
    expect(policy.isDetailStale(last, now: now), isTrue);
  });

  test('cada recurso respeta su propio TTL', () {
    const custom = SyncPolicy(
      catalogTtl: Duration(hours: 1),
      detailTtl: Duration(hours: 48),
    );
    final last = now.subtract(const Duration(hours: 2));

    expect(custom.isCatalogStale(last, now: now), isTrue);
    expect(custom.isDetailStale(last, now: now), isFalse);
  });
}
