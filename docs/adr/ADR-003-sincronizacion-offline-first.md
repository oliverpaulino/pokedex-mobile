# ADR-003 — Sincronización offline-first: reinicio desde 0 con upsert

- **Estado:** Aceptada
- **Fecha:** 2026-11-20
- **Responsables:** Samuel Olivo, Oliver Paulino

## Contexto

La primera ejecución y la reconexión deben llenar la base local sin bloquear la UI, sin duplicar registros y sin borrar datos válidos. El avance exige que el catálogo siga disponible después de reiniciar la app sin conexión.

## Decisión

- La sincronización se dispara en cuatro momentos:
  1. **Inicio** de la app (`CatalogSyncScheduler.start`).
  2. **Reconexión**, cuando el health check pasa de offline/no disponible a online.
  3. **Intervalo periódico** de 15 min; solo descarga si el catálogo venció.
  4. **Manual** con pull-to-refresh o con el botón de actualizar/reintentar.
- **Vigencia:** un recurso está desactualizado si nunca tuvo éxito, si su última sincronización exitosa superó el TTL o si la última operación falló. TTL por defecto: **24 h** para catálogo y detalle (`SyncPolicy`). Una operación fallida se reintenta aunque el `lastSuccessAt` anterior siga vigente.
- La sincronización automática y periódica usan `loadIfStale()`; el pull-to-refresh y los botones usan `load()`, que siempre fuerza.
- `CatalogLoader.load()` y `PokemonDetailLocalRepository.refreshDetail(id)` son **single-flight**: llamadas concurrentes sobre el mismo recurso comparten la operación en curso, así la actualización automática, la periódica y el refresco por ID de POK-63 no duplican peticiones.
- La carga del catálogo empieza en `offset = 0` y pide páginas de 20 hasta cubrir `totalCount`. Cada página se guarda con `repository.savePokemon(...)`: validación, transacción Drift, `insertOnConflictUpdate` por `id` y recreación de las relaciones de tipos.
- El detalle por ID se consulta solo al abrir la pantalla si no hay datos o si venció su TTL. La UI observa `watchDetail` (Drift) y nunca bloquea la lectura local; la respuesta remota se valida y persiste antes de que el stream la emita.
- Reintentos acotados del catálogo: hasta **3 intentos** para `NetworkFailure`, `TimeoutFailure`, `RateLimitFailure` y `GraphqlFailure` (PA-08). El retardo base es **1 s → 2 s** con jitter del 50–100 %.
- El estado se persiste en `sync_metadata` con una clave por recurso: `pokemon_catalog` y `pokemon_detail:<id>`. Guarda `lastSuccessAt`, estado y último error. Los fallos no se lanzan a la UI; se reflejan en ese estado.
- La sincronización escribe solo tablas de datos remotos. `favorite`, `trivia_result`, `trivia_answer` y `app_setting` no se tocan.

## Alternativas consideradas

1. **Reanudar desde el último offset:** ahorra red, pero requiere gestionar consistencia del cursor y recuperación tras interrupciones; más complejo para este avance.
2. **Borrar y volver a insertar todo:** simple, pero deja ventanas con datos vacíos y pierde `updated_at`.
3. **Descargar el catálogo completo de una vez:** menos llamadas, pero más memoria y sin progreso visible.
4. **Sin reintentos:** un fallo de red momentáneo dejaría la carga en `failed` sin recuperación.

## Consecuencias

- **Positivo:** implementación predecible e idempotente; la UI ve datos progresivamente; una interrupción no deja registros duplicados ni parciales visibles. Los cuatro disparadores comparten el mismo mecanismo single-flight, por lo que no generan operaciones duplicadas.
- **Negativo:** cada carga completa vuelve a recorrer páginas ya descargadas. El coste se compensa con el TTL de 24 h, la paginación acotada y el upsert local.
- **Estado actual del avance:** inicio, reconexión, intervalo periódico y pull-to-refresh/botón están integrados; la última sincronización se registra por recurso (`pokemon_catalog`, `pokemon_detail:<id>`). La búsqueda remota específica por texto no se implementó: el catálogo se busca localmente sobre lo ya sincronizado.
