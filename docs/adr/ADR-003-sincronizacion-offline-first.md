
# ADR-003 — Sincronización offline-first, integridad y atomicidad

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

Una interrupción de red o el cierre inesperado de la aplicación no debe
dejar datos parciales visibles ni metadatos de sincronización inconsistentes
(PS-07, RNF-RES-04 y PA-09).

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
  cubrir `totalCount`. Las entidades se acumulan en memoria hasta completar
  la descarga.

- Se comprueba que el total remoto permanezca consistente, que no existan
  páginas vacías inesperadas ni identificadores duplicados.

- Una vez completada la descarga, se ejecuta una transacción Drift que
  incluye la persistencia del catálogo y la confirmación de los metadatos
  de sincronización.

- `CatalogIntegrity` calcula un hash SHA-256 de los campos del catálogo
  persistidos en SQLite y otro de los campos recibidos de PokeAPI.

- Los valores se serializan utilizando JSON con un orden fijo de campos.
  Los tipos se comparan de acuerdo con su posición.

- Si los hashes coinciden, se omite la escritura del registro del catálogo.
  Si son diferentes, se registra la diferencia y se restaura el dato remoto
  mediante upsert. Los registros inexistentes se insertan.

- Los hashes no se almacenan en SQLite. Se calculan directamente sobre los
  datos locales y remotos durante cada comprobación.

- El detalle por ID comprueba los campos del catálogo y persiste la respuesta
  completa validada, independientemente del resultado del hash, porque
  contiene habilidades, movimientos, evoluciones y otros datos adicionales.

- Los datos del detalle y sus metadatos se confirman dentro de la misma
  transacción. Las lecturas de sus tablas relacionadas se realizan sobre
  una vista transaccional coherente.

- La UI observa Drift y no espera a las consultas GraphQL para mostrar
  los datos locales.

- Reintentos acotados del catálogo: hasta **3 intentos** para `NetworkFailure`,
  `TimeoutFailure`, `RateLimitFailure` y `GraphqlFailure` (PA-08).
  El retardo base es **1 s → 2 s** con jitter del 50–100 %.

- El estado se persiste en `sync_metadata` con una clave por recurso:
  `pokemon_catalog` y `pokemon_detail:<id>`. Guarda `lastSuccessAt`,
  estado y último error.

- La sincronización escribe solo datos remotos y metadatos de sincronización.
  `favorite`, `trivia_result`, `trivia_answer` y `app_setting` no se modifican.
  Las filas principales de Pokémon conservan sus identificadores.

## Recuperación de sincronizaciones interrumpidas (POK-30)

La estrategia seleccionada es el reinicio de la sincronización del catálogo
desde `offset = 0`, sin persistir páginas pendientes ni cursores.

### Interrupción de red

- Los fallos remotos utilizan la política de reintentos existente.
- Durante un reintento se conserva la descarga acumulada en memoria.
- Si se agotan los intentos, se descarta la descarga y se registra `failed`.
- El catálogo previamente confirmado permanece disponible.
- `lastSuccessAt` conserva la fecha de la última sincronización exitosa.
- Al recuperar la disponibilidad de GraphQL, el scheduler solicita
  nuevamente la sincronización.
- Un detalle abierto puede reintentar su actualización al recuperar el servicio.

### Cierre inesperado de la aplicación

- Si el cierre ocurre durante la descarga, los datos acumulados en memoria
  se pierden sin afectar al catálogo persistido.
- Si ocurre durante una transacción no confirmada, SQLite revierte las
  escrituras pendientes.
- Al volver a abrir SQLite, `beforeOpen` convierte los estados residuales
  `running` y `waitingRetry` en `failed`.
- Se registra `interrupted` como código de error y se conserva `lastSuccessAt`.
- El catálogo reinicia su sincronización desde `offset = 0`.
- Los detalles interrumpidos se recuperan cuando se vuelven a consultar.

### Atomicidad

Las solicitudes GraphQL se ejecutan fuera de las transacciones.

Cuando la descarga del catálogo está completa, se confirman las entidades,
sus relaciones y los metadatos de éxito dentro de una transacción.

Si falla cualquier escritura, se revierte la operación y se registra
el fallo sin modificar la última sincronización exitosa.

La interfaz recibe los cambios del catálogo después de confirmar la
transacción. Las sincronizaciones del catálogo y de cada detalle son
operaciones independientes.

## Alternativas consideradas

1. **Reanudar desde el último offset:** ahorra red, pero requiere gestionar
   consistencia del cursor y recuperación tras interrupciones.

2. **Borrar y volver a insertar todo:** puede afectar la integridad referencial
   y provocar pérdidas de datos asociados al usuario.

3. **Descargar el catálogo completo de una vez:** reduce llamadas, pero
   incrementa el tamaño de la respuesta remota.

4. **Sin reintentos:** un fallo de red momentáneo dejaría la carga en failed
   sin recuperación.

5. **Guardar un hash en cada registro:** requiere modificar el esquema y
   mantener metadatos adicionales.

6. **Sobrescribir siempre el catálogo:** restaura los datos, pero genera
   escrituras innecesarias incluso cuando no existen diferencias.

7. **Confirmar cada página por separado:** reduce el uso de memoria y
   permite mostrar datos progresivamente, pero deja visible una
   sincronización parcial cuando ocurre una interrupción.

8. **Utilizar tablas temporales de sincronización:** evita acumular todos
   los registros en memoria, pero aumenta la complejidad del esquema y
   de la recuperación.

## Consecuencias

- **Positivo:** implementación idempotente, detección explícita de diferencias,
  preservación de los datos del usuario y restauración autoritativa.

- **Positivo:** se evita reescribir registros del catálogo cuyos hashes
  coinciden con PokeAPI.

- **Positivo:** una descarga interrumpida no publica una actualización
  parcial del catálogo.

- **Positivo:** los datos confirmados y sus metadatos de éxito son atómicos.

- **Positivo:** no requiere migraciones, tablas adicionales ni cambios
  en las consultas GraphQL.

- **Negativo:** cada comprobación global recorre las páginas del catálogo,
  incluso cuando la última sincronización sigue vigente.

- **Negativo:** se realizan consultas locales y cálculos SHA-256 adicionales
  para determinar si es necesario restaurar cada registro.

- **Negativo:** se mantienen temporalmente en memoria las entidades de
  todas las páginas descargadas.

- **Negativo:** tras agotar los reintentos o cerrar la aplicación, la siguiente
  sincronización comienza desde el principio.

- **Negativo:** en la primera descarga, el catálogo no se publica hasta
  completar su sincronización.

- **Limitación:** sin acceso a PokeAPI se conservan los datos locales y la
  restauración se realiza cuando vuelve a estar disponible el servicio.

- **Limitación:** el catálogo periódico cubre formas predeterminadas.
  Las demás formas se comprueban al consultar su detalle.

- **Limitación:** no se eliminan automáticamente registros sin equivalente
  remoto, para preservar las referencias de los datos del usuario.

- **Limitación:** la paginación por offset no proporciona una instantánea
  inmutable del servidor durante toda la descarga.

## Verificación de PA-09

1. Sincronizar el catálogo y registrar su última sincronización exitosa.
2. Iniciar una nueva sincronización mediante pull-to-refresh.
3. Desactivar la conexión mientras se descargan las páginas.
4. Verificar que los datos previamente confirmados permanecen disponibles.
5. Comprobar que los metadatos reflejan la espera de reintento o el fallo.
6. Restablecer la conexión y verificar la recuperación automática.
7. Repetir la prueba cerrando forzosamente la aplicación durante la descarga.
8. Reabrir la aplicación y verificar la recuperación de los estados residuales.
9. Comprobar que la sincronización reinicia desde offset = 0 y termina
   sin generar duplicados ni perder favoritos o resultados de trivia.
