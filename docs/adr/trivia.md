
# Trivia: ¿Quién es este Pokémon?

## Requisitos

- RF-TRV-01: identificación de Pokémon mediante su silueta.
- RF-TRV-02: puntuación y tiempo límite por pregunta.
- RF-TRV-05: preparación de partidas con datos locales suficientes.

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

- Dominio: `PartidaTrivia`, `PreguntaTrivia`, `RespuestaTrivia`
  y contrato `TriviaRepository`.
- Datos: `TriviaLocalRepository`, encargado de seleccionar Pokémon
  y obtener imágenes disponibles.
- Presentación: `TriviaPantalla`, responsable de mostrar el estado,
  gestionar el temporizador y recibir las interacciones del usuario.
- Riverpod: inyección del repositorio y acceso a la base compartida.

## Siluetas

La silueta se genera aplicando un filtro negro a la imagen original
mediante `BlendMode.srcIn`, conservando su transparencia.

No se almacenan imágenes adicionales para las siluetas.

## Disponibilidad offline

El umbral mínimo para iniciar una partida es de 5 Pokémon diferentes
con imágenes disponibles y decodificables.

Las imágenes se obtienen en el siguiente orden:

1. Archivos locales registrados en SQLite.
2. Caché compartida de imágenes.
3. Descarga cuando se permite utilizar la red.

Se permiten hasta 10 intentos de descarga de imágenes por preparación,
con un timeout de 5 segundos por intento.

Las imágenes superiores a 2 MiB no se utilizan en la trivia.

Las cinco preguntas se preparan antes de iniciar el temporizador.
La partida puede continuar sin conexión después de su preparación.

Si no existen datos suficientes, se presenta un mensaje explicativo.

## Temporizador

Cada pregunta utiliza un Stopwatch para medir el tiempo transcurrido
y un Timer periódico para actualizar la interfaz.

El temporizador se detiene al responder, al agotarse el tiempo
o al abandonar la pantalla.

## Navegación

La trivia se encuentra en la barra de navegación principal.
Cambiar a otra sección descarta la partida en curso.

## Alcance pendiente

- RF-TRV-03: persistencia de resultados y ranking local.
- RF-TRV-04: logros visuales.
- RF-TRV-06: internacionalización español/inglés.

Las tablas `trivia_result` y `trivia_answer` ya existen y se utilizarán
en la implementación de la persistencia de partidas.

La prueba completa PA-11 requiere incorporar estas funcionalidades
pendientes.
