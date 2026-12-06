
# ADR-003 — Sincronización offline-first e integridad del catálogo

- **Estado:** Aceptada
- **Fecha:** 2026-11-20
- **Responsables:** Samuel Olivo, Oliver Paulino

## Contexto

La primera ejecución y la reconexión deben llenar la base local sin bloquear
la UI, sin duplicar registros y sin borrar datos válidos.

El catálogo debe permanecer disponible después de reiniciar la aplicación
sin conexión.

PokeAPI es la fuente autoritativa del catálogo. Las alteraciones locales
deben detectarse y restaurarse sin afectar los datos del usuario
(OF-19, OF-20, OF-21, PS-11, PS-12 y PA-16).

## Decisión

- La sincronización y comprobación de integridad se disparan en cinco momentos:
  1. **Inicio** de la app (`CatalogSyncScheduler.start`).
  2. **Reconexión**, cuando el health check pasa de offline/no disponible a online.
  3. **Intervalo periódico** de 15 min mientras GraphQL esté disponible.
  4. **Manual** con pull-to-refresh o con el botón de actualizar/reintentar.
  5. **Detalle**, mediante una consulta específica por ID al abrirlo.

- **Vigencia:** un recurso está desactualizado si nunca tuvo éxito, si su última
  sincronización exitosa superó el TTL o si la última operación falló.
  TTL por defecto: **24 h** para catálogo y detalle (`SyncPolicy`).

- Las comprobaciones obligatorias de integridad no dependen del TTL.
  Los disparadores del catálogo utilizan `CatalogLoader.load()`.

- `CatalogLoader.load()` y `PokemonDetailLocalRepository.refreshDetail(id)`
  son **single-flight**. Las llamadas concurrentes sobre el mismo recurso
  comparten la operación en curso.

- La carga del catálogo empieza en `offset = 0` y pide páginas de 20 hasta
  cubrir `totalCount`. Cada página se procesa mediante
  `repository.savePokemon(...)`.

- `CatalogIntegrity` calcula un hash SHA-256 de los campos del catálogo
  persistidos en SQLite y otro de los campos recibidos de PokeAPI.

- Los valores se serializan utilizando JSON con un orden fijo de campos.
  Los tipos se comparan de acuerdo con su posición.

- Si los hashes coinciden, se omite la escritura del registro del catálogo.
  Si son diferentes, se registra la diferencia y se restaura el dato remoto
  mediante upsert. Los registros inexistentes se insertan.

- La comparación y restauración se ejecutan dentro de una transacción Drift.

- Los hashes no se almacenan en SQLite. Se calculan directamente sobre los
  datos locales y remotos durante cada comprobación.

- El detalle por ID comprueba los campos del catálogo y persiste la respuesta
  completa validada, independientemente del resultado del hash, porque
  contiene habilidades, movimientos, evoluciones y otros datos adicionales.

- La UI observa Drift y nunca bloquea la lectura local durante la
  comprobación o actualización remota.

- Reintentos acotados del catálogo: hasta **3 intentos** para `NetworkFailure`,
  `TimeoutFailure`, `RateLimitFailure` y `GraphqlFailure` (PA-08).
  El retardo base es **1 s → 2 s** con jitter del 50–100 %.

- El estado se persiste en `sync_metadata` con una clave por recurso:
  `pokemon_catalog` y `pokemon_detail:<id>`. Guarda `lastSuccessAt`,
  estado y último error.

- La sincronización escribe solo datos remotos y metadatos de sincronización.
  `favorite`, `trivia_result`, `trivia_answer` y `app_setting` no se modifican.
  Las filas principales de Pokémon conservan sus identificadores.

## Alternativas consideradas

1. **Reanudar desde el último offset:** ahorra red, pero requiere gestionar
   consistencia del cursor y recuperación tras interrupciones.

2. **Borrar y volver a insertar todo:** puede afectar la integridad referencial
   y provocar pérdidas de datos asociados al usuario.

3. **Descargar el catálogo completo de una vez:** menos llamadas, pero mayor
   consumo de memoria y sin progreso visible.

4. **Sin reintentos:** un fallo de red momentáneo dejaría la carga en failed
   sin recuperación.

5. **Guardar un hash en cada registro:** requiere modificar el esquema y
   mantener metadatos adicionales.

6. **Sobrescribir siempre el catálogo:** restaura los datos, pero genera
   escrituras innecesarias incluso cuando no existen diferencias.

## Consecuencias

- **Positivo:** implementación idempotente, detección explícita de diferencias,
  preservación de los datos del usuario y restauración autoritativa.

- **Positivo:** se evita reescribir registros del catálogo cuyos hashes
  coinciden con PokeAPI.

- **Positivo:** no requiere migraciones, tablas adicionales ni cambios
  en las consultas GraphQL.

- **Negativo:** cada comprobación global recorre las páginas del catálogo,
  incluso cuando la última sincronización sigue vigente.

- **Negativo:** se realizan consultas locales y cálculos SHA-256 adicionales
  para determinar si es necesario restaurar cada registro.

- **Limitación:** sin acceso a PokeAPI se conservan los datos locales y la
  restauración se realiza cuando vuelve a estar disponible el servicio.

- **Limitación:** el catálogo periódico cubre formas predeterminadas.
  Las demás formas se comprueban al consultar su detalle.

- **Limitación:** no se eliminan automáticamente registros sin equivalente
  remoto, para preservar las referencias de los datos del usuario.

- **Estado actual del avance:** inicio, reconexión, intervalo periódico,
  apertura del detalle y pull-to-refresh integran la comprobación de
  integridad. La última sincronización se registra por recurso.
