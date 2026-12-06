
# Trivia: ¿Quién es este Pokémon?

## Requisitos

- RF-TRV-01: identificación de Pokémon mediante su silueta.
- RF-TRV-02: puntuación y tiempo límite por pregunta.
- RF-TRV-03: ranking local y persistencia de resultados.
- RF-TRV-04: logros visuales con umbrales definidos.
- RF-TRV-05: ejecución con datos locales suficientes.

## Reglas

- Cada partida contiene 5 Pokémon diferentes.
- Cada pregunta tiene un límite de 15 segundos.
- Una respuesta correcta suma 100 puntos.
- Las respuestas incorrectas y los tiempos agotados suman 0 puntos.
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
- Riverpod: inyección de repositorios y observación reactiva del historial.

## Siluetas

La silueta se genera mediante un filtro negro aplicado sobre la imagen
original con BlendMode.srcIn, conservando su transparencia.

No se almacenan imágenes adicionales para las siluetas.

## Disponibilidad offline

El umbral mínimo para iniciar una partida es de 5 Pokémon diferentes
con imágenes disponibles y decodificables.

Las imágenes se obtienen en el siguiente orden:

1. Archivos locales registrados en SQLite.
2. Caché compartida de imágenes.
3. Descarga cuando se permite utilizar la red.

Se permiten hasta 10 intentos de descarga por preparación, con un timeout
de 5 segundos por intento.

Las imágenes superiores a 2 MiB no se utilizan en la trivia.

Las cinco preguntas se preparan antes de iniciar el temporizador.
Una partida preparada puede continuar sin conexión.

Si no existen datos suficientes, se presenta un mensaje explicativo.

## Temporizador

Cada pregunta utiliza un Stopwatch para medir el tiempo transcurrido
y un Timer periódico para actualizar la interfaz.

El temporizador se detiene al responder, al agotarse el tiempo
o al abandonar la pantalla.

## Persistencia de resultados (POK-45)

Al responder la última pregunta se registra automáticamente la partida
en SQLite.

La tabla trivia_result almacena:

- id: identificador de la partida.
- score: puntuación obtenida.
- correct_answers: cantidad de respuestas correctas.
- played_at: fecha de la partida.

La tabla trivia_answer almacena:

- id: identificador de la respuesta.
- trivia_result_id: partida a la que pertenece.
- pokemon_id: Pokémon de la pregunta.
- correct: indica si la respuesta fue correcta.

Las respuestas incorrectas y los tiempos agotados se almacenan
con correct = false.

La persistencia se realiza dentro de una única transacción.
Si falla cualquier inserción, se revierte la partida completa.

Solo se guardan partidas con las cinco preguntas respondidas.
Las partidas abandonadas antes de completarse no generan resultados.

La interfaz evita iniciar guardados concurrentes o volver a guardar
una partida cuyo resultado ya fue confirmado.

Si falla la persistencia, el usuario puede reintentar mientras la pantalla
permanezca abierta. Las partidas aún no confirmadas no se recuperan
después de un cierre inesperado de la aplicación.

## Ranking local

El ranking muestra las diez mejores partidas registradas en SQLite.

Criterios de ordenación:

1. Mayor puntuación.
2. Fecha de partida más reciente.
3. Identificador de partida descendente.

Los resultados se observan mediante un stream de Drift, por lo que
el ranking se actualiza automáticamente.

Las estadísticas y los logros consideran todas las partidas guardadas,
no solamente las diez primeras.

## Logros

| Logro | Umbral |
| --- | --- |
| Primer paso | Completar al menos 1 partida. |
| Partida perfecta | Obtener 500 puntos en una partida. |
| Experto Pokémon | Acumular al menos 20 respuestas correctas. |
| Entrenador veterano | Completar al menos 10 partidas. |

Los logros se calculan utilizando el historial persistido en trivia_result.
No requieren una tabla adicional.

Los logros desbloqueados se representan mediante iconos dorados,
un indicador de confirmación y el texto Desbloqueado.

Los logros bloqueados se muestran en gris, con un candado
y el texto Bloqueado.

Los logros permanecen desbloqueados mientras se conserve el historial
que satisface sus condiciones.

## Separación de datos del usuario

Las partidas y respuestas constituyen datos locales del usuario.

No se envían a PokeAPI ni se sobrescriben durante las sincronizaciones
del catálogo.

El ranking y los logros funcionan sin conexión a Internet.

## Navegación

La trivia se encuentra en la barra de navegación principal.

Cambiar a otra sección descarta la partida en curso.

El ranking y los logros se consultan desde la pantalla inicial
de trivia o desde el resultado de una partida guardada.

## Pruebas

- Persistencia de una partida y sus cinco respuestas.
- Rechazo de partidas incompletas.
- Rollback ante errores de persistencia.
- Ordenación del ranking.
- Desbloqueo de logros según sus umbrales.
- Conservación del historial después de reiniciar la aplicación.

Las pruebas automatizadas se encuentran en:

- test/trivia_test.dart, si se incorporaron las pruebas del juego.
- test/trivia_historial_test.dart.

## Alcance pendiente

- RF-TRV-06: internacionalización español/inglés.
- Validación completa de PA-11 en el dispositivo de demostración.
