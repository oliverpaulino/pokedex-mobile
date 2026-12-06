
# Trivia: ¿Quién es este Pokémon?

## Requisitos

- RF-TRV-01: identificación mediante siluetas.
- RF-TRV-02: puntuación y tiempo límite.
- RF-TRV-03: ranking local y persistencia.
- RF-TRV-04: logros visuales.
- RF-TRV-05: ejecución offline con datos suficientes.
- RF-TRV-06: disponibilidad en español e inglés.
- OF-09: ejecución utilizando datos locales suficientes.
- PA-11: prueba de aceptación de trivia offline.

## Reglas

- Cada partida contiene 5 Pokémon diferentes.
- El límite de tiempo es de 15 segundos por pregunta.
- Una respuesta correcta suma 100 puntos.
- Una respuesta incorrecta o un tiempo agotado suma 0 puntos.
- La puntuación máxima es de 500 puntos.
- Los nombres se comparan sin distinguir mayúsculas de minúsculas.
- Los espacios entre palabras se normalizan como guiones.
- Cada pregunta admite una única respuesta.
- Después de responder se revela la imagen original y el nombre.
- El usuario avanza manualmente a la siguiente pregunta.

## Arquitectura

### Dominio

- PartidaTrivia.
- PreguntaTrivia.
- RespuestaTrivia.
- ResultadoTrivia.
- ResumenTrivia.
- LogroTrivia.
- TriviaRepository.
- TriviaHistorialRepository.

### Datos

- TriviaLocalRepository: selección de Pokémon e imágenes.
- TriviaHistorialLocalRepository: persistencia y consulta de partidas.

### Presentación

- TriviaPantalla: ejecución del juego.
- TriviaHistorialPantalla: ranking, estadísticas y logros.
- Riverpod: inyección de dependencias y observación del historial.
- IdiomaNotifier: gestión reactiva del idioma.
- SelectorIdioma: selección de español o inglés.

## Siluetas

Las siluetas se generan aplicando un filtro negro mediante
BlendMode.srcIn sobre la imagen original.

No se requieren imágenes adicionales para las siluetas.

## Temporizador

Cada pregunta utiliza un Stopwatch para medir el tiempo transcurrido
y un Timer periódico para actualizar la interfaz.

El temporizador se detiene al responder, al agotarse el tiempo
o al abandonar la pantalla.

## Persistencia de resultados

Los resultados se registran automáticamente en SQLite después
de responder la última pregunta.

La tabla trivia_result almacena:

- id: identificador de la partida.
- score: puntuación.
- correct_answers: cantidad de aciertos.
- played_at: fecha de la partida.

La tabla trivia_answer almacena:

- id: identificador de la respuesta.
- trivia_result_id: partida asociada.
- pokemon_id: Pokémon de la pregunta.
- correct: indica si la respuesta fue correcta.

Las respuestas incorrectas y los tiempos agotados se representan
con correct = false.

El resultado y las cinco respuestas se guardan dentro de una única
transacción. Si falla alguna inserción, se revierte toda la operación.

Las partidas incompletas no se guardan.

La interfaz evita iniciar guardados concurrentes o repetir un guardado
ya confirmado.

Si falla la persistencia, puede reintentarse mientras la pantalla
permanezca abierta.

## Ranking local

Se muestran las diez mejores partidas almacenadas en SQLite.

Criterios de ordenación:

1. Puntuación descendente.
2. Fecha descendente.
3. Identificador descendente.

El ranking se actualiza reactivamente mediante un stream de Drift.

Las estadísticas y los logros consideran todo el historial.

## Logros

| Logro | Umbral |
| --- | --- |
| Primer paso | Completar 1 partida. |
| Partida perfecta | Obtener 500 puntos en una partida. |
| Experto Pokémon | Acumular 20 respuestas correctas. |
| Entrenador veterano | Completar 10 partidas. |

Los logros se calculan a partir de los resultados persistidos.
No requieren tablas adicionales.

Los logros desbloqueados se muestran mediante iconos dorados
y un indicador de confirmación.

Los logros bloqueados se muestran en gris y con un candado.

También se incluye el estado mediante texto para no depender
exclusivamente del color.

## Funcionamiento offline (POK-46)

### Umbral mínimo

Para iniciar una partida se necesitan al menos cinco Pokémon
diferentes almacenados en SQLite, correspondientes a sus formas
predeterminadas, con nombre e imagen disponible y decodificable.

El umbral se define mediante PartidaTrivia.cantidadPreguntas.

Se utiliza el mismo valor que la cantidad de preguntas para evitar
repetir Pokémon dentro de una partida.

Una URL almacenada en SQLite no se considera una imagen disponible.

### Obtención de imágenes

El repositorio utiliza el siguiente orden:

1. Archivos locales registrados en SQLite.
2. Archivos existentes en la caché compartida.
3. Descarga de imágenes si la conectividad lo permite.

No se descargan imágenes cuando la preparación se solicita offline.

Antes de realizar descargas se comprueba la presencia de una interfaz
de red mediante connectivity_plus.

La presencia de una interfaz no garantiza acceso efectivo a Internet.

Se mantienen los siguientes límites:

- 10 intentos de descarga por preparación.
- Timeout de 5 segundos por intento.
- Tamaño máximo de 2 MiB por imagen utilizada en la trivia.

Las imágenes se validan y se mantienen en memoria antes de comenzar
la partida.

Durante la ejecución de una partida no es necesario consultar PokeAPI
ni descargar imágenes.

### Datos insuficientes

Si existen menos de cinco Pokémon con imágenes utilizables,
se impide iniciar la partida y se informa:

- La cantidad de Pokémon disponibles.
- La cantidad mínima requerida.
- La acción sugerida para obtener más imágenes.

El usuario puede reintentar después de consultar más Pokémon
con conexión a Internet.

El ranking y los logros continúan disponibles aunque no existan
datos suficientes para iniciar una partida nueva.

### Limitaciones

La disponibilidad offline depende de la conservación de las imágenes
locales y de los archivos de caché.

Si el sistema elimina archivos de caché, puede ser necesario descargar
nuevamente las imágenes.

Los resultados de trivia se conservan independientemente de la caché
de imágenes.

## Internacionalización (POK-46)

La trivia está disponible en español e inglés.

El idioma se selecciona desde el AppBar del juego o del historial.

La aplicación utiliza:

- IdiomaNotifier para gestionar el idioma mediante Riverpod.
- Locale para representar el idioma seleccionado.
- flutter_localizations para localizar los componentes Material.
- Una extensión de BuildContext para traducir los textos propios.

Se traducen:

- Instrucciones y preguntas.
- Botones y mensajes.
- Tiempo y puntuaciones.
- Resultados de partidas.
- Ranking y estadísticas.
- Nombres y descripciones de logros.
- Estados del indicador de conectividad.
- Etiquetas de accesibilidad propias de la trivia.

El idioma puede cambiarse sin reiniciar la partida.

El temporizador continúa normalmente durante la selección de idioma.

El español es el idioma predeterminado después de reiniciar la app.
La selección se conserva durante la sesión actual.

Los nombres de Pokémon utilizan los nombres almacenados del catálogo
de PokeAPI, independientemente del idioma seleccionado.

La internacionalización completa del catálogo y detalle no forma
parte de esta implementación.

## Separación de datos del usuario

Las partidas, respuestas y logros constituyen datos locales
del usuario.

No se envían a PokeAPI ni se modifican durante las sincronizaciones
del catálogo.

El ranking y los logros pueden consultarse completamente offline.

## Navegación

La trivia se encuentra en la barra de navegación principal.

Cambiar a otra sección descarta la partida en curso.

El ranking y los logros se consultan desde la pantalla inicial
o después de guardar una partida completa.

## Prueba de aceptación PA-11

### Datos suficientes

1. Sincronizar el catálogo.
2. Consultar al menos cinco Pokémon con imágenes descargadas.
3. Desactivar Wi-Fi y datos móviles.
4. Cerrar y reabrir la aplicación.
5. Entrar en Trivia.
6. Iniciar y completar una partida.
7. Verificar siluetas, puntuación y tiempo límite.
8. Comprobar que el resultado y sus respuestas se guarden.
9. Consultar el ranking y los logros.
10. Reiniciar y verificar que los resultados permanezcan guardados.

### Datos insuficientes

1. Utilizar una instalación de prueba con menos de cinco Pokémon
   con imágenes locales disponibles.
2. Desactivar la conexión.
3. Intentar iniciar una partida.
4. Verificar el mensaje explicativo y el botón de reintento.
5. Comprobar que no se inicia el temporizador.

### Idiomas

1. Abrir la trivia en español.
2. Seleccionar inglés desde el AppBar.
3. Verificar la traducción de las instrucciones y los mensajes.
4. Jugar una partida en inglés.
5. Consultar el ranking y los logros.
6. Cambiar nuevamente a español.
7. Comprobar que los resultados no cambian ni se duplican.

## Pruebas automatizadas

Las pruebas de disponibilidad local y cambio de idioma están en:

test/trivia_offline_test.dart

La validación completa de PA-11 debe realizarse en el dispositivo
de demostración.
