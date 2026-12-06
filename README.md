
# Pokédex (Flutter)

Aplicación Flutter de catálogo Pokémon con enfoque offline-first: consulta el
catálogo desde la API GraphQL de PokeAPI, lo persiste en SQLite (Drift) y lo
presenta desde la base local.

## Arquitectura por capas

El proyecto se organiza por *features* y capas dentro de cada feature:

- **Presentación** (`lib/features/**/presentation/`, `lib/core/widgets/`)
    - UI y estado de pantalla (p. ej. `CatalogoPantalla`, providers de vista).
    - Indicador de conexión/sincronización (`IndicadorConectividad`).
- **Dominio** (`lib/features/**/domain/`, `lib/core/*` cuando aplica)
    - Entidades y contratos: `Pokemon`, `PokemonRepository`, `CatalogLoadInfo/Status`,
      `AppFailure` y sus variantes.
    - Sin dependencias de Flutter/UI ni de detalles de infraestructura.
- **Datos** (`lib/features/**/data/`)
    - Implementaciones y adaptadores: data source remoto GraphQL (Ferry),
      DTOs/mappers, repositorio local (Drift), cargador del catálogo y store de estado.
    - Comparación de integridad entre datos locales y remotos.
- **Infraestructura/core y composición** (`lib/core/`, `lib/app/`)
    - Base de datos y tablas Drift, configuración/cliente de red, providers de
      inyección/composición (`ProviderScope`/Riverpod) y punto de entrada (`main.dart`).

Flujo principal: `UI → providers → loader/repositorio → (remote data source / SQLite)`.

## Dependencias justificadas

Definidas en `pubspec.yaml`:

| Dependencia | Rol |
| --- | --- |
| `flutter_riverpod` | Gestión de estado e inyección de dependencias (providers, streams reactivos). |
| `drift`, `drift_flutter`, `path_provider`, `path` | Persistencia local SQLite tipada y reactiva (`watch`), esquema/migraciones. |
| `ferry`, `ferry_flutter`, `gql_http_link` | Cliente GraphQL tipado para consultar PokeAPI y mapear respuestas generadas. |
| `go_router` | Enrutamiento declarativo (base para navegación de la app). |
| `cached_network_image` | Carga y caché de imágenes de Pokémon. |
| `connectivity_plus` | Detección de interfaces de red y cambios de conectividad, complementada con un health check real de GraphQL. |
| `flutter_localizations` | Soporte de localización de Flutter. |
| `crypto` | Generación de hashes SHA-256 para detectar diferencias entre el catálogo local y PokeAPI. |
| Dev: `drift_dev`, `ferry_generator`, `build_runner`, `gql_exec`, `flutter_lints`, `flutter_test` | Generación de código (Drift/Ferry) y calidad/pruebas. |

## Timeout

- **Timeout de red explícito:** `15 s` (`graphqlRequestTimeout`).
    - Definición: `lib/core/network/network_config.dart`.
    - Aplicación: `lib/features/pokemon/data/remote/pokemon_remote_data_source.dart`
      (`.timeout(timeout)` en cada solicitud del catálogo).
- **Health check de conectividad:** `5 s` al consultar `fetchCatalog(limit: 1, offset: 0)`
  (`lib/features/pokemon/data/sync/connection_checker.dart`).

## Estrategia de sincronización (offline-first)

- Carga paginada del catálogo desde `offset = 0` (páginas de 20) hasta cubrir
  `totalCount`, **siempre reiniciando** (sin reanudación por offset) y guardando
  mediante upsert idempotente en SQLite.
- Disparadores: **inicio**, **reconexión**, **intervalo de 15 min** y
  **pull-to-refresh/botón**. Todos realizan una comprobación de integridad
  mediante `CatalogLoader.load()`.
- **Vigencia:** catálogo y detalle vencen a las **24 h** (`SyncPolicy`); también
  se considera desactualizado lo que nunca sincronizó o cuya última operación
  falló. Las comprobaciones obligatorias de integridad se realizan
  independientemente de esta vigencia.
- Estados persistidos por recurso en `sync_metadata`: catálogo
  (`pokemon_catalog`) y detalle (`pokemon_detail:<id>`), con `lastSuccessAt`,
  estado y último error.
- Reintentos: hasta **3 intentos** para fallos de red, timeout, rate limit y
  GraphQL. Backoff exponencial con jitter del 50–100 % del retardo base y
  registro en consola.
- `waitingRetry` se persiste durante la espera y `failed` al agotar los intentos.
- Catálogo y detalle son **single-flight** por recurso: auto, periódico, manual
  y refresco por ID comparten la operación en curso para un mismo recurso.
- El detalle se lee siempre de Drift; al abrirlo se consulta PokeAPI en segundo
  plano, se comprueba la integridad del catálogo y la respuesta se
  valida/persiste antes de emitirse a la UI.
- **PA-08:** la caída de GraphQL puede simularse desde el botón de depuración
  del indicador de conectividad, sin desconectar la red ni reconstruir la app.
- Detalle: [ADR-002](docs/adr/ADR-002-graphql-paginacion.md) y
  [ADR-003](docs/adr/ADR-003-sincronizacion-offline-first.md).

## Integridad del catálogo (POK-29 / PA-16)

PokeAPI es la fuente autoritativa de los datos del catálogo. SQLite es la
fuente observable de la interfaz.

`CatalogIntegrity` calcula un hash SHA-256 de los datos locales y otro de
los datos remotos, utilizando una representación JSON con un orden fijo.

Se incluyen el identificador, número nacional, nombre, forma predeterminada,
URLs de imágenes, especie, generación, tipos ordenados por posición y
estadísticas base cuando existe información remota suficiente.

No se incluyen favoritos, puntuaciones, logros, preferencias, fechas de
sincronización ni rutas locales de imágenes.

Si los hashes coinciden, no se reescribe el registro del catálogo. Si son
diferentes, se registra la diferencia en consola y se restaura el registro
mediante los datos de PokeAPI. Los Pokémon inexistentes se insertan.

La comparación y restauración se realizan dentro de una transacción Drift.
Los hashes se calculan durante la sincronización y no necesitan persistirse.

### Frecuencia de comprobación

- Al iniciar la aplicación.
- Al recuperar la disponibilidad de GraphQL.
- Cada 15 minutos mientras GraphQL esté disponible.
- Al abrir el detalle de un Pokémon, mediante la consulta por ID.
- Al actualizar manualmente el catálogo.

El detalle conserva su persistencia completa, incluso si el hash de los
campos del catálogo coincide, porque contiene información adicional.

Las comprobaciones no bloquean la navegación y no sobrescriben datos
válidos cuando falla la consulta remota.

### Separación de datos del usuario

La sincronización modifica únicamente datos provenientes de PokeAPI y
metadatos de sincronización. No elimina los registros principales de Pokémon
ni modifica las tablas `favorite`, `trivia_result`, `trivia_answer` o
`app_setting`.

### Prueba de aceptación PA-16

1. Sincronizar el catálogo con la API disponible.
2. Agregar un Pokémon a favoritos y conservar resultados de trivia.
3. Abrir la base SQLite con un inspector compatible.
4. Modificar localmente el nombre o tipo de un Pokémon sincronizado.
5. Abrir su detalle, reiniciar la aplicación, reconectar la red o esperar
   la siguiente comprobación periódica.
6. Comprobar en consola que se detectaron hashes diferentes.
7. Verificar que el dato se restauró con la versión de PokeAPI.
8. Comprobar que favoritos y resultados de trivia permanecen intactos.

Ejemplo de alteración mediante SQL:

```sql
UPDATE pokemon
SET name = 'Pokemon alterado'
WHERE id = 25;
```

## Simulación de API caída (POK-27 / PA-08)

El botón con icono de insecto del indicador de conectividad está disponible
solo en modo debug (`flutter run`). Comparte el estado de simulación entre
el catálogo y el detalle mediante `graphqlUnavailabilityProvider`.

1. Mantener Wi-Fi o datos móviles activos y ejecutar la app en modo debug.
2. Sincronizar el catálogo y abrir algún detalle para disponer de datos locales.
3. Pulsar el botón **Simular caída de API**. El icono cambia a su estado seleccionado.
4. Verificar que el indicador muestra **Servicio no disponible**, no Offline.
5. Ejecutar pull-to-refresh: el catálogo conserva los datos locales, reintenta
   hasta tres veces y registra el fallo de GraphQL si no se desactiva la simulación.
6. Abrir un detalle no descargado o forzar su actualización para comprobar el
   fallo remoto; los detalles ya persistidos continúan disponibles.
7. Desactivar Wi-Fi y datos móviles mientras la simulación sigue activa:
   el indicador debe mostrar **Offline**. Restablecer la red: debe mostrar
   **Servicio no disponible**.
8. Pulsar **Desactivar simulación de caída de API**. Si el servicio real está
   disponible, el indicador recupera Online tras la comprobación y la confirmación
   de recuperación de 2 segundos. El scheduler vuelve a comprobar el catálogo.
   También puede refrescarse manualmente y volver a abrir o actualizar el detalle.

Mientras la simulación está activa, las fuentes remotas lanzan `GraphqlFailure`
antes de enviar nuevas solicitudes. Las respuestas de solicitudes ya iniciadas
se descartan si la simulación sigue activa al recibirlas. No se cancelan las
solicitudes en curso ni se modifican la conectividad real, la URL de GraphQL,
las imágenes externas o los datos guardados en SQLite. La simulación comienza
inactiva en cada nuevo inicio de la aplicación.

## Indicador global de conectividad

El indicador distingue cuatro estados principales:

- **Online:** servicio GraphQL disponible.
- **Offline:** no se detectan interfaces de red disponibles.
- **Servicio no disponible:** existe una interfaz de red activa,
  pero la consulta GraphQL falla.
- **Sincronizando:** existen operaciones activas de actualización
  y no hay un fallo de disponibilidad conocido.

La disponibilidad se verifica al iniciar, ante cambios de red y
periódicamente cada 30 segundos mediante una consulta GraphQL real.

Los fallos remotos se notifican inmediatamente al monitor.
La recuperación requiere una segunda comprobación después de
2 segundos, aplicando histéresis para reducir el parpadeo.

El contador reactivo de sincronizaciones activas incluye tanto
el catálogo como los detalles individuales.

Una barra de progreso indeterminada proporciona retroalimentación
durante la sincronización sin bloquear la navegación.

Para más información, consultar
[ADR-004](docs/adr/ADR-004-indicador-conectividad.md).

## Decisiones arquitectónicas (ADR)

Cada ADR explica el contexto, la decisión, las alternativas consideradas y las
consecuencias de forma breve:

| ADR | Decisión |
| --- | --- |
| [ADR-001](docs/adr/ADR-001-arquitectura-por-capas.md) | Capas por funcionalidad y base local como fuente de verdad de la interfaz. |
| [ADR-002](docs/adr/ADR-002-graphql-paginacion.md) | GraphQL con Ferry, paginación `limit`/`offset`, timeout y errores traducidos. |
| [ADR-003](docs/adr/ADR-003-sincronizacion-offline-first.md) | Carga desde `offset = 0`, comprobación SHA-256, restauración mediante upsert y reintentos con backoff. |
| [ADR-004](docs/adr/ADR-004-indicador-conectividad.md) | Indicador con detección de red, health check real de GraphQL, histéresis y contador de sincronizaciones activas. |

## Limitaciones conocidas del avance

- La carga siempre reinicia desde `offset = 0`; no hay reanudación por cursor (ADR-003).
- La búsqueda por texto es local sobre el catálogo ya sincronizado; no dispara una consulta remota específica.
- Una caída silenciosa del servicio puede no detectarse hasta una solicitud
  remota o el siguiente health check.
- Una interfaz de red activa no garantiza acceso efectivo a Internet.
- La comprobación de integridad necesita acceso a PokeAPI para determinar
  la versión autoritativa del catálogo.
- La comprobación periódica recorre el catálogo de formas predeterminadas.
  Las otras formas se restauran al consultar sus detalles.
- No se eliminan automáticamente registros locales sin equivalente remoto
  para evitar afectar referencias de favoritos y trivia.

## Historial de commits

El repositorio conserva el desarrollo incremental (`git log --all --graph --oneline`)
y los pull requests `#1`–`#12`. Contribuciones verificables con
`git shortlog -sne --all`:

| Integrante | Commits | Aportes representativos |
| --- | ---: | --- |
| Samuel Olivo | 23 | `075c2b0` estructura Clean Arch; `cf12441` cliente Ferry; `173a755` query GraphQL; `55d8d02` data source + timeout; `402b2e9` simplificación de sincronización; `9aa466c` pruebas y documentación. |
| Oliver Paulino (`oliverjpaulinop`, `Oliver Paulino Perez`) | 31 | `77586e5` inicialización; `f1dd071` base local; `a4bd1f3` repositorio con upsert; `fc52c23` UI del catálogo; `27e90cb` imágenes offline; `5b0b1ee` tablas locales; `8b389da` merge final. |

## Desarrollo

```sh
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```
