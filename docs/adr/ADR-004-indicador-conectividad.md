
# ADR-004 — Indicador de conectividad con health check real

- **Estado:** Aceptada
- **Fecha:** 2026-11-20
- **Responsables:** Samuel Olivo, Oliver Paulino

## Contexto

El indicador global debe distinguir la ausencia de conectividad de red
de la indisponibilidad del servicio GraphQL (IND-02, IND-05).
También debe separar conexión de sincronización: estar online no
significa que los datos estén actualizados.

El indicador debe reaccionar automáticamente a los cambios de red,
evitar parpadeos y permitir la navegación durante la sincronización.

## Decisión

- `connectivity_plus` detecta la presencia de interfaces de red
  y notifica sus cambios.
- `ConnectionChecker.check()` ejecuta una consulta real a la API:
  `fetchCatalog(limit: 1, offset: 0)` con timeout de 5 segundos.
- Traducción del resultado:
  - ausencia de interfaces de red → `offline`;
  - consulta GraphQL exitosa → `online`;
  - fallo remoto con red presente → `serviceUnavailable`.
- `ConnectionMonitor` administra el estado mediante un `Notifier`
  de Riverpod.
- La disponibilidad se comprueba al iniciar la aplicación, ante
  cambios de red y periódicamente cada 30 segundos.
- Los fallos conocidos del catálogo y del detalle se notifican
  inmediatamente al monitor de conectividad.
- Se aplica histéresis asimétrica: los fallos se reflejan inmediatamente,
  mientras que la recuperación requiere una segunda comprobación
  después de 2 segundos.
- Se utiliza un identificador de revisión para evitar que respuestas
  antiguas sobrescriban estados de conectividad más recientes.
- `SyncActivity` mantiene un contador reactivo de sincronizaciones
  activas del catálogo y de los detalles individuales.
- `IndicadorConectividad` compone ambas dimensiones:
  - sin conectividad, muestra Offline;
  - con un fallo remoto conocido y red presente, muestra
    Servicio no disponible;
  - durante una sincronización con conexión disponible o en
    verificación, muestra Sincronizando;
  - con el servicio disponible y sin sincronización, muestra Online.
- El indicador utiliza una barra de progreso indeterminada durante
  la sincronización, sin bloquear la navegación.
- Siempre combina icono, texto y Semantics, mostrando la procedencia
  local de los datos, la última sincronización del catálogo y
  el estado de espera de reintento cuando corresponda.

## Alternativas consideradas

1. Utilizar exclusivamente connectivity_plus: permite conocer
   las interfaces de red disponibles, pero no garantiza que
   GraphQL responda correctamente.
2. Hacer ping al host: el servidor puede responder aunque
   la API falle.
3. Mostrar solo el estado de sincronización: no distingue
   offline de servicio no disponible.
4. Comprobar solo al abrir la pantalla: el indicador quedaría
   desactualizado.
5. Utilizar un booleano para indicar sincronización: no permite
   representar correctamente varias operaciones simultáneas.

## Consecuencias

- Positivo: el indicador refleja la disponibilidad conocida
  del servicio y permite navegar mientras se sincroniza.
- Positivo: la recuperación confirmada reduce los cambios visuales
  molestos ante variaciones breves.
- Positivo: los fallos de consultas remotas pueden reflejarse
  sin esperar al siguiente health check.
- Negativo: se agrega la dependencia connectivity_plus y se
  realizan comprobaciones periódicas adicionales.
- Limitación: una interfaz de red activa no garantiza acceso
  efectivo a Internet.
- Limitación: una caída silenciosa del servicio puede no detectarse
  hasta la siguiente consulta o comprobación periódica.
- Relación con la sincronización: la actividad actual se mantiene
  en memoria mediante SyncActivity. Los resultados, errores y
  fechas de sincronización se conservan en sync_metadata.
