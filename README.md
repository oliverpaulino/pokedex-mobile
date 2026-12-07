# Pokédex (Flutter)

Proyecto final de Desarrollo de Aplicaciones Móviles de la PUCMM, desarrollado por **Samuel Olivo** y **Oliver Paulino**.

La aplicación permite consultar el catálogo y el detalle de Pokémon, buscar y filtrar, guardar favoritos y jugar una trivia. Obtiene los datos de [PokéAPI GraphQL](https://pokeapi.co/graphql) y los persiste en SQLite. La interfaz lee la base local, lo que permite navegar mientras se actualizan los datos y consultar el contenido descargado sin conexión.

## Requisitos de ejecución

- Git y Flutter **3.47.0 o posterior** con Dart **3.13.0 o posterior y menor que 4.0.0**, según [pubspec.lock](pubspec.lock).
- **Android:** SDK de Android, dispositivo o emulador, y JDK 17 para compilar el proyecto Gradle.
- **iOS:** macOS con Xcode y un simulador o dispositivo configurado. El proyecto declara iOS 15 como destino mínimo.
- Conexión a Internet para instalar las dependencias y descargar los datos e imágenes que se quieran consultar offline. El endpoint público de GraphQL se configura en el código y la app no requiere cuentas ni claves de API.

## Instalación y desarrollo

Desde una terminal, clona el repositorio en la rama `main` y ejecuta la app.

```sh
git clone --branch main https://github.com/oliverpaulino/pokedex-mobile.git
cd pokedex-mobile
flutter doctor
flutter pub get
flutter devices
flutter run
```

Si hay varios dispositivos disponibles, usa `flutter run -d ID_DEL_DISPOSITIVO`. Para probar offline, ejecuta la app primero con red, deja que se descargue el catálogo y abre los detalles e imágenes que quieras conservar.

Los archivos generados de Drift y Ferry están versionados. Si modificas las tablas de Drift, las consultas o el esquema GraphQL, regénéralos con `dart run build_runner build --delete-conflicting-outputs`. Ejecuta `flutter analyze` y `flutter test` para comprobar el proyecto.

## Tecnologías y justificación

| Tecnología | Uso en el proyecto |
| --- | --- |
| Flutter, Dart y Material 3 | Interfaz móvil, navegación con `NavigationBar`, `IndexedStack` y `Navigator`, y estados visuales compartidos. |
| `flutter_riverpod` | Inyección de repositorios y fuentes remotas, observación de cambios en la base local y gestión del estado de las pantallas. |
| `drift` y `drift_flutter` | SQLite con consultas tipadas y reactivas, transacciones, migraciones y claves foráneas. |
| `ferry` y `gql_http_link` | Cliente para operaciones GraphQL tipadas y transporte HTTP hacia PokéAPI. |
| `connectivity_plus` | Detecta interfaces de red disponibles y cambios de conectividad. Una consulta GraphQL complementa esa información. |
| `cached_network_image` y `flutter_cache_manager` | Carga y almacenamiento en caché de imágenes. La trivia puede reutilizar los archivos de la caché compartida. |
| `flutter_localizations` | Localización de componentes de Flutter en español e inglés. Los textos de la app se traducen con una extensión de `BuildContext`. |
| `crypto` | Calcula SHA-256 para comparar los campos locales del catálogo con los remotos. |
| `share_plus` y `path_provider` | Guardan temporalmente la Pokémon Card como imagen y la comparten con el menú nativo. |
| `dynamic_color` y `material_ui` | Obtienen el esquema dinámico del sistema y lo convierten a un esquema de colores de Flutter. |
| `build_runner`, `drift_dev`, `ferry_generator` y `gql_exec` | Generación de código de Drift y de las operaciones tipadas de GraphQL. |
| `flutter_lints` y `flutter_test` | Reglas de análisis estático y pruebas unitarias y de widgets. |

[pubspec.yaml](pubspec.yaml) también declara `go_router`, `ferry_flutter` y `path`, sin importaciones directas en el código de la aplicación.

## Arquitectura y estructura del proyecto

La **presentación** contiene widgets y providers de vista. El **dominio** define entidades, contratos y fallos de la aplicación. La **capa de datos** implementa los repositorios, las fuentes remotas, el mapeo y la sincronización. Riverpod conecta las implementaciones con sus consumidores en [lib/app/providers.dart](lib/app/providers.dart). Consulta el [ADR-001](docs/adr/arquitectura-por-capas.md).

```mermaid
flowchart TD
    UI["Pantallas Flutter"] --> RP["Providers Riverpod"]
    RP --> D["Contratos y entidades del dominio"]
    RP --> R["Repositorios y sincronización"]
    R --> D
    R --> G["Ferry y PokéAPI GraphQL"]
    R --> S["SQLite con Drift"]
    S -->|"Streams de datos persistidos"| RP
```

| Ruta | Responsabilidad |
| --- | --- |
| [lib/main.dart](lib/main.dart) y [lib/app/](lib/app/) | Punto de entrada, navegación principal e inyección de dependencias. |
| [lib/core/](lib/core/) | Base de datos, cliente GraphQL, traducción de errores, tema, localización e indicador de conectividad. |
| [lib/features/pokemon/](lib/features/pokemon/) | Catálogo, filtros, detalle y sincronización, organizados en `data/`, `domain/` y `presentation/`. |
| [lib/features/favorites/](lib/features/favorites/) | Gestión y consulta local de favoritos. |
| [lib/features/trivia/](lib/features/trivia/) | Juego, historial, ranking y logros. |
| [lib/features/settings/](lib/features/settings/) | Preferencias de idioma, tema y color dinámico. |
| [lib/graphql/](lib/graphql/) | Esquema GraphQL y código generado compartido. |
| [test/](test/) y [docs/adr/](docs/adr/) | Pruebas automatizadas y registros de decisiones arquitectónicas. |

## Estrategia Offline-First y Online-Preferred

- **Con conexión:** la app muestra primero lo que hay en SQLite. Los datos obtenidos de PokéAPI se validan y se guardan antes de que la interfaz reciba los cambios mediante los streams de Drift.
- **Sin conexión:** siguen disponibles la búsqueda, los filtros, la ordenación, los favoritos y los detalles previamente guardados. Las imágenes descargadas pueden recuperarse de la caché y se muestra un recurso de respaldo cuando una imagen no está disponible.
- **Primera ejecución sin datos:** la interfaz permite navegar mientras se carga el catálogo. Las secciones muestran sus estados iniciales o vacíos si aún no tienen contenido local.
- **Ante un fallo remoto:** se conserva la última versión local válida. Los favoritos, preferencias y resultados de trivia se guardan en SQLite y pueden consultarse después de cerrar y volver a abrir la app.

## GraphQL y paginación

Las operaciones se envían a `https://graphql.pokeapi.co/v1beta2` con Ferry y `FetchPolicy.NetworkOnly`.

| Operación | Estrategia |
| --- | --- |
| [PokemonCatalog](lib/features/pokemon/data/graphql/pokemon_catalog.graphql) | Consulta formas predeterminadas ordenadas por ID. Empieza en `offset = 0` y pide páginas de **20** mediante `limit` y `offset`. El agregado remoto devuelve `totalCount`. Se avanza por la cantidad recibida hasta alcanzar ese total. |
| [PokemonDetail](lib/features/pokemon/data/graphql/pokemon_detail.graphql) | Consulta una forma por su **ID de PokéAPI** y solicita textos para el idioma indicado, con inglés como respaldo en los campos compatibles. Es una operación independiente de la descarga paginada. |
| Comprobación de conectividad | Reutiliza `PokemonCatalog` con `limit = 1` y `offset = 0`. La consulta comprueba disponibilidad y su resultado no se guarda como sincronización del catálogo. |

El timeout es de **15 s** por solicitud de catálogo o detalle y de **5 s** para la comprobación de conectividad. Los errores de red, timeout, GraphQL, respuesta parcial y límite de solicitudes se traducen a fallos del dominio. El cargador comprueba que las páginas tengan un total consistente y que el lote no contenga IDs duplicados. [ADR-002](docs/adr/graphql-paginacion.md)

## Sincronización

| Disparador | Comportamiento actual |
| --- | --- |
| Inicio de la aplicación | El sincronizador intenta una carga completa, antes de que el monitor termine de verificar la conexión. |
| Transición a `online` | Intenta una carga completa al confirmar por primera vez el servicio o al recuperarlo. |
| Intervalo de **15 min** | Intenta una carga completa si el último estado del monitor es `online`. |
| Actualización manual del catálogo | Deslizar hacia abajo o pulsar **Reintentar** en el banner de sincronización solicita una carga completa. |
| Apertura del detalle o recuperación del servicio con el detalle abierto | Consulta por ID en segundo plano si nunca se sincronizó, si la última operación falló o si la última carga exitosa tiene **24 h** o más. Actualizar el detalle manualmente fuerza la consulta. |

El sincronizador del catálogo llama a `CatalogLoader.load()`. Existe `loadIfStale()` con una vigencia de 24 h, pero los disparadores actuales del catálogo usan la carga completa. Si coinciden varios disparadores del catálogo, comparten la operación en curso. El detalle también comparte su operación en curso para un mismo ID. La descarga global y las consultas por ID tienen claves y ciclos de sincronización propios.

```mermaid
flowchart TD
    T["Inicio, servicio online, intervalo o acción manual"] --> C["CatalogLoader comparte la carga activa"]
    C -->|"Empieza en offset 0"| P["Consulta la página del offset actual"]
    P --> V{"Resultado de la página"}
    V -->|"Fallo transitorio con intentos disponibles"| R["Registra la espera y reintenta con backoff"]
    R --> P
    V -->|"Página válida, faltan registros"| O["Avanza el offset"]
    O --> P
    V -->|"Lote completo y válido"| A["Compara y guarda datos y metadatos en una transacción"]
    V -->|"Fallo definitivo"| F["Registra el fallo y conserva el catálogo anterior"]
    A --> U["Drift emite los datos a la pantalla"]
```

- **Reintentos:** el catálogo permite **3 intentos en total por página** ante fallos de red, timeout, límite de solicitudes o error GraphQL. Las esperas son de **0.5 a 1 s** y **1 a 2 s**, con backoff exponencial y jitter. La espera se registra como `waitingRetry`. Un fallo definitivo queda en `failed` y conserva la fecha del último éxito. El detalle registra sus fallos por ID y puede volver a consultarse al recuperar el servicio o mediante una actualización manual.
- **Atomicidad:** el catálogo reúne las páginas antes de confirmar los datos y los metadatos en una transacción. Si se interrumpe una ejecución, al reabrir la base los estados pendientes de ejecución se marcan como fallidos con código `interrupted`. La siguiente carga empieza desde la primera página.
- **Integridad (OF-19 a OF-21):** `CatalogIntegrity` compara hashes SHA-256 de campos como la identidad de la forma, la especie, las URLs de imágenes, los tipos y las estadísticas disponibles. Si hay cambios remotos o alteraciones locales, el upsert restaura los campos del catálogo con la versión de PokéAPI. La comprobación se aplica a los registros del catálogo al sincronizar y al Pokémon individual cuando se obtiene su detalle remoto. Los datos propios del usuario se conservan. [ADR-003](docs/adr/sincronizacion-offline-first.md)

## Persistencia local

Se utiliza la base SQLite `pokedex`, con **esquema Drift 3** y claves foráneas activadas al abrirla. El ID de PokéAPI identifica una forma concreta. Varias formas de una especie pueden tener el mismo número nacional. El esquema completo está en [pokemon_tables.dart](lib/core/database/pokemon_tables.dart) y las migraciones en [app_database.dart](lib/core/database/app_database.dart).

**Catálogo y relaciones del detalle**

```mermaid
erDiagram
    POKEMON_SPECIES o|--o{ POKEMON : "agrupa formas"
    POKEMON ||--o| POKEMON_STATS : "tiene"
    POKEMON ||--o{ POKEMON_TYPE : "clasifica"
    TYPE ||--o{ POKEMON_TYPE : "asigna"
    POKEMON ||--o{ POKEMON_ABILITY : "posee"
    ABILITY ||--o{ POKEMON_ABILITY : "asocia"
    POKEMON ||--o{ POKEMON_MOVE : "aprende"
    MOVE ||--o{ POKEMON_MOVE : "asocia"
```

**Favoritos y trivia**

```mermaid
erDiagram
    POKEMON ||--o| FAVORITE : "se guarda"
    POKEMON ||--o{ TRIVIA_ANSWER : "aparece en"
    TRIVIA_RESULT ||--o{ TRIVIA_ANSWER : "registra"
```

| Datos | Tablas y relaciones |
| --- | --- |
| Catálogo y detalle | `pokemon` referencia a `pokemon_species`; `pokemon_stats` guarda las estadísticas por forma. `pokemon_type`, `pokemon_ability` y `pokemon_move` relacionan cada forma con sus tipos, habilidades y movimientos. |
| Evoluciones y efectividad | `evolution` relaciona dos especies. `type_efficacy` guarda el factor de daño entre un tipo atacante y uno defensor. |
| Datos del usuario | `favorite` registra un favorito por forma. `trivia_result` y `trivia_answer` guardan cada partida terminada y sus respuestas en una sola transacción. `app_setting` guarda idioma, apariencia, búsqueda y filtros. Los logros se calculan desde el historial de trivia. |
| Metadatos de sincronización | `sync_metadata` guarda estado, fecha del último éxito y errores para `pokemon_catalog` y para cada `pokemon_detail:<id>`. |
| Imágenes | Las URLs y posibles rutas locales se guardan en `pokemon`. Los archivos de imagen se leen del almacenamiento local o de la caché cuando están disponibles. |

## Gestión de conectividad

El [monitor](lib/features/pokemon/data/sync/connection_monitor.dart) comprueba al iniciar, cuando cambia la red y cada **30 s**. Si `connectivity_plus` detecta una interfaz activa, envía una consulta real a GraphQL. Para pasar a `online` desde otro estado confirma el éxito con una segunda comprobación **2 s** después. La actividad del catálogo y de los detalles se contabiliza por separado.

| Estado visible | Condición |
| --- | --- |
| **Conectado** | GraphQL respondió correctamente y no hay una sincronización activa. |
| **Desconectado** | No se detectan interfaces de red activas. |
| **Servicio no disponible** | Hay una interfaz activa, pero se detectó un fallo remoto, como un timeout, error GraphQL o límite de solicitudes. |
| **Sincronizando** | Hay una actualización activa y el monitor está conectado o verificando. Se muestra una barra de progreso indeterminada. |

Mientras espera la primera confirmación sin una sincronización activa, el indicador muestra **Verificando conexión**. El indicador presenta el estado con texto e icono, anuncia la información mediante `Semantics` y muestra el origen SQLite, la última sincronización exitosa del catálogo y si hay un reintento en espera. [ADR-004](docs/adr/indicador-conectividad.md)

## Funcionalidades implementadas

- **Catálogo:** búsqueda local por nombre o número, filtros por tipo y generación y ordenación por número, nombre o total de estadísticas base.
- **Detalle:** consulta por ID, selección de formas, sprites shiny, estadísticas, habilidades, movimientos, evoluciones, efectividad de tipos e información de región y juegos.
- **Favoritos:** alta y baja offline, botón animado y pantalla dedicada. Hay transiciones Hero desde catálogo y favoritos hacia el detalle.
- **Pokémon Card:** vista previa y opción para compartir una imagen con el Pokémon y sus estadísticas mediante el menú nativo.
- **Trivia:** cinco siluetas distintas, **15 s** por pregunta y **100 puntos** por acierto. Incluye ranking local y logros. Para iniciar offline, necesita **cinco Pokémon con imágenes locales utilizables**. Si faltan, muestra la cantidad disponible y cómo conseguir más. [Reglas y umbrales de logros](docs/adr/trivia.md#logros)
- **Ajustes y accesibilidad:** español e inglés, temas claro, oscuro y del sistema, y color dinámico donde esté disponible. El indicador y controles relevantes incluyen etiquetas de accesibilidad.

## Verificación y demostración

Hay pruebas automatizadas de esquema y consultas SQLite, persistencia de datos del usuario, atomicidad ante interrupciones, política de vigencia, mensajes de error y reglas de trivia. Están en [test/](test/). Los escenarios de aceptación del PDF se comprueban en vivo, en un dispositivo o emulador.

### PA-08 · Fallo de GraphQL con red activa

1. Ejecuta `flutter run` en modo debug, mantén Wi-Fi o datos móviles activos y sincroniza el catálogo.
2. Pulsa **Simular caída de API** en el indicador de conectividad. Verifica que aparezca **Servicio no disponible**.
3. Desliza hacia abajo en el catálogo y comprueba que se conservan los datos locales y que la consola registra los reintentos. Abre un detalle sin descargar o actualiza uno para comprobar el fallo en la consulta por ID.
4. Desactiva la simulación. Cuando GraphQL vuelva a responder y el monitor confirme la recuperación, se intentará sincronizar el catálogo de nuevo.

- **PA-09** · Para comprobar la recuperación después de una pérdida de red o cierre durante una descarga, sigue la [verificación del ADR-003](docs/adr/sincronizacion-offline-first.md#verificación-de-pa-09).
- **PA-11** · Para comprobar el umbral offline, el ranking y los logros, sigue el [escenario de trivia](docs/adr/trivia.md#prueba-de-aceptación-pa-11). El idioma se cambia desde Ajustes en la versión actual.

### PA-16 · Restauración de una alteración local

1. Con la API disponible, sincroniza el catálogo. Guarda un favorito y un resultado de trivia para comprobar que se conservan.
2. Abre la base del dispositivo con un inspector SQLite y altera un Pokémon descargado. Por ejemplo:

   ```sql
   UPDATE pokemon
   SET name = 'Pokemon alterado'
   WHERE id = 25;
   ```

3. Fuerza una actualización del catálogo o espera la siguiente sincronización programada. También puedes actualizar manualmente el detalle de ese ID.
4. Confirma en consola que se detectó la diferencia y en la app que se restauró el nombre de PokéAPI. Verifica que el favorito y el resultado de trivia se conserven.

## Decisiones arquitectónicas

Los registros de [docs/adr/](docs/adr/) documentan el contexto, las decisiones, las alternativas y sus consecuencias. La carpeta también contiene las reglas y verificaciones de trivia.

| Documento | Contenido |
| --- | --- |
| [ADR-001](docs/adr/arquitectura-por-capas.md) | Organización por funcionalidad y capas, con SQLite como fuente observable. |
| [ADR-002](docs/adr/graphql-paginacion.md) | Ferry, paginación por `limit` y `offset`, timeout y traducción de errores. |
| [ADR-003](docs/adr/sincronizacion-offline-first.md) | Comprobación SHA-256, upsert y reintentos ante errores remotos. |
| [ADR-004](docs/adr/indicador-conectividad.md) | Disponibilidad real de GraphQL, confirmación de recuperación y actividad de sincronización. |
| [Trivia](docs/adr/trivia.md) | Reglas, ranking, umbrales de logros, persistencia y funcionamiento offline. La sección de idioma describe una versión previa. En `main`, se selecciona desde Ajustes y se guarda en SQLite. |

## Limitaciones conocidas

- Cada carga completa empieza en `offset = 0` y publica el lote completo al confirmar la transacción. La primera ejecución permite navegar enseguida, pero el catálogo inicial aparece de una vez. PA-01 describe una incorporación progresiva.
- La búsqueda por nombre o número consulta SQLite. La opción **Abrir Pokémon por ID** obtiene el detalle desde GraphQL si todavía no está almacenado y el servicio responde.
- La apertura de un detalle vigente reutiliza los datos locales. Mientras dure la vigencia de **24 h**, la verificación de integridad por ID requiere una actualización manual. El catálogo mantiene sus comprobaciones automáticas.
- La caché de imágenes puede ser eliminada por el sistema. La trivia offline depende de que queden cinco imágenes utilizables.
- Una interfaz de red activa puede carecer de acceso real a Internet. Una caída silenciosa de GraphQL se detecta con el siguiente chequeo o con una consulta que falle.
- El chequeo periódico de **30 s** equivale a **120 comprobaciones programadas por hora** con la app activa. Las comprobaciones envían una solicitud si hay una interfaz de red activa. Las cargas de catálogo y las consultas de detalle se suman a ese tráfico. PokéAPI publica un límite GraphQL de **100 solicitudes por hora por IP**. [Política de PokéAPI GraphQL](https://pokeapi.co/graphql)
- La carga periódica recorre formas predeterminadas. Otras formas se actualizan al consultar su detalle. Los registros locales que dejan de aparecer en el catálogo remoto permanecen para conservar las referencias de favoritos y trivia.

## Autoría e historial

| Integrante | Aportes verificables |
| --- | --- |
| Samuel Olivo | Estructura por capas, cliente Ferry, sincronización atómica, trivia, internacionalización y temas. Commits `075c2b0`, `cf12441`, `4363dbb`, `5953b0c`, `e2e78e9` y `a87e75c`. |
| Oliver Paulino | Base SQLite, repositorio local, catálogo, favoritos, formas y shiny, tarjeta compartible y accesibilidad. Commits `77586e5`, `a4bd1f3`, `fc52c23`, `9bc33a3`, `40327a8`, `5a4e02c` y `519a65b`. |

Las contribuciones pueden consultarse con `git log --all --graph --oneline`, `git shortlog -sne HEAD` y el [historial de pull requests](https://github.com/oliverpaulino/pokedex-mobile/pulls?q=is%3Apr).

El proyecto usa las bibliotecas externas indicadas en la tabla de tecnologías y datos e imágenes de PokéAPI. Drift y Ferry generan código a partir de las tablas y operaciones del proyecto. Se utilizó ChatGPT/Codex para revisar el flujo de sincronización y conectividad y para redactar esta actualización de la documentación.
