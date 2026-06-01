# 🎬 CosechaPro — Guion de demo (5 minutos)

> Script exacto para presentar el proyecto en una entrevista de Flutter. Duración objetivo: **5 minutos**. Tres pantallas grabadas como respaldo por si falla el WiFi.

---

## Setup previo (hacer 2 min antes de la llamada)

1. Backend corriendo en una terminal: `dart run build/bin/server.dart` (ver puerto 8080 OK).
2. Chrome con web admin abierto: `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080`.
3. Huawei conectado por USB con `adb reverse tcp:8080 tcp:8080` y app instalada.
4. Toggle de avión del Huawei a mano (físico en bandera de notificaciones).
5. Modo presentador del navegador, ventana ~1280×800.
6. **Video screencast del demo completo** en `~/Videos/cosechapro-demo.mp4` por si el WiFi cae.

---

## Guion (5:00)

### 0:00 — 0:30 · Pitch (30s)

> "Esto es CosechaPro, plataforma para cooperativas cafetaleras de Guatemala. Anacafé tiene 300+ cooperativas registradas; hoy capturan pesos en cuadernos físicos. La app digitaliza el flujo: el productor lleva su café a la báscula, el operario captura, se calcula la liquidación con precio internacional en vivo, y el gerente ve todo en un dashboard. Una sola codebase Flutter sirve web admin y app móvil. Backend Dart full-stack."

*[Mostrar README.md sección "Por qué este proyecto importa" mientras se dice]*

### 0:30 — 1:30 · Web admin: dashboard + precio en vivo (60s)

*[Abrir Chrome en `localhost:port` mostrando el dashboard]*

> "El gerente abre y ve los KPIs del día: kilos cosechados, productores activos, liquidaciones pendientes, alerta de los que faltan KYC. Acá arriba — esto es lo interesante — **el precio del café del día está en vivo por WebSocket**. Hoy es un mock con random walk, pero conectarlo a la API real de ICE Coffee C es cambiar la URL del backend."

*[Esperar 5s a que llegue un tick para que se vea la flecha verde/roja del cambio]*

> "Y este chart muestra los últimos 7 días de cosecha."

### 1:30 — 2:30 · Productor + liquidación (60s)

*[Click en "Productores" → click en "Don Aurelio Cux Mateo"]*

> "Cada productor tiene historial de entregas, anticipos pendientes y datos KYC. Don Aurelio tiene su DPI validado con módulo 11 — el algoritmo guatemalteco real. Si alguien crea un productor con DPI inválido, el form lo bloquea en vivo."

*[Tab "Anticipos" → "Generar liquidación"]*

> "Para liquidar, selecciono el período, las entregas y los anticipos. La fórmula está acá: peso ponderado por factor de calidad y humedad, descontando anticipos. Si una entrega tiene humedad > 18% queda como RECHAZADA y se excluye del cálculo — esto está testeado, es regla de negocio real del café."

*[Click "Generar PDF" — se abre la vista previa de impresión]*

> "Y genera el comprobante PDF que firma el productor."

### 2:30 — 3:45 · Móvil basculista: offline-first (75s)

*[Cambiar a la pantalla del Huawei conectado]*

> "Acá está la app del operario de báscula. Botón gigante porque la usa al sol con guantes."

*[Activar modo avión en el celular]*

> "Modo avión activado. Capturo una nueva entrega: escaneo el QR del productor, peso, humedad, calidad."

*[Llenar los campos manualmente]*

> "Guardo. **Sin internet**. La entrega va a SQLite local con Drift. Acá ven 'Pendiente de subir'."

*[Mostrar la lista con el ícono de nube tachada]*

> "Desactivo el modo avión..."

*[Desactivar modo avión, esperar ~5s]*

> "...y el SyncService la sube sola. Listo, ahora aparece en el web admin del gerente sin que nadie tocara nada."

*[Volver a Chrome, refrescar la lista de entregas del productor — debe aparecer la nueva]*

### 3:45 — 4:30 · OCR + mapa (45s)

*[Volver al Huawei, en la pantalla de nueva entrega]*

> "El diferenciador del basculista: en vez de tipear el peso, apunta la cámara a la pantalla de la báscula y ML Kit lo lee."

*[Tap "OCR", apuntar a un número impreso o pantalla — el peso se rellena]*

> "Si detecta múltiples números, pregunta cuál es el peso."

*[En Chrome, click en "Mapa"]*

> "Y desde el dashboard, el gerente ve sus fincas en el mapa. Cada marker es una finca con coordenadas reales de Huehuetenango, Antigua, San Marcos y Cobán. Tocando un marker, ve datos del productor y kg cosechados en los últimos 90 días. Tiles OSM, cero costo de API."

### 4:30 — 5:00 · Cierre técnico (30s)

> "Lo que hace que esto sea defendible como código Flutter: package compartido entre web, móvil y backend — un solo lugar para los modelos del dominio, tipado punta a punta. Riverpod con AsyncValue para loading/error/data sin StatefulWidget. Drift para offline-first serio. 22 tests unitarios cubriendo DPI, humedad y cálculo de liquidación. Material 3 con paleta del café guatemalteco — sin AI-generic-blue. **4 semanas de sprint con tags por hito, todo en GitHub.**"

*[Mostrar `git log --oneline` rápido]*

> "Preguntas?"

---

## Puntos a evidenciar (si el reviewer pregunta)

| Pregunta probable | Respuesta |
|---|---|
| "¿Por qué Dart en backend y no Node?" | Modelos compartidos, refactor seguro, sin diferencias de tipo entre cliente y server. Dart Frog es prometedor y demuestra que el stack escala. |
| "¿Cómo manejás conflictos en sync?" | Last-write-wins por `capturedAt` del cliente, idempotente por `localId` (UUID). Para Fase 1 es suficiente; para producción con múltiples básculas concurrentes se introducirían CRDTs. |
| "¿Por qué no usaste un ORM en backend?" | Para 6 entidades y un demo, SQLite raw queries son más legibles y rápidas. Si crece, drift_dev sirve también en server. |
| "¿Cobertura de tests?" | No buscamos 100%. Cubrimos lo no-negociable: la lógica de cálculo y el validador de DPI. Tests de widget/integration en próximas iteraciones. |
| "¿Por qué Decimal y no double?" | `0.1 + 0.2 = 0.30000000000000004`. En una liquidación que el productor lee, eso se ve horrible. Decimal con conversores en JSON. |
| "¿Multi-tenant?" | El schema ya tiene `cooperative_id` en producers y users, hardcoded a 1. Para multi se agrega un selector en login y se filtra en repos. |
| "¿Internacionalización?" | Setup `intl` desde día 1 (arb files). En Fase 2 quiero agregar kaqchikel o quiché para el productor — empatía cultural Guatemala. |

---

## Backup si falla algo

- **WiFi caído**: video grabado en `~/Videos/cosechapro-demo.mp4`. Decir "ya que estamos sin internet, déjame mostrarte el video que grabé del demo completo".
- **Backend muerto**: refrescar Chrome muestra error con `_ErrorView` (pantalla pulida, no error técnico). Decir "esto demuestra el manejo de errores con `AsyncValue.error`".
- **Móvil desconectado**: continuar con web. La parte mobile-first se ve igual en Chrome con DevTools en modo móvil.
- **OCR no detecta**: tipear manualmente. Decir "en buenas condiciones de luz funciona; el campo manual siempre está disponible como fallback".

---

## Después del demo (cierre)

Compartir el link del repo y los 3 archivos para que el reviewer explore después:
- `README.md` — pitch y cómo correr.
- `docs/BUSINESS_RULES.md` — fórmulas y reglas del dominio.
- `docs/DOMAIN_MODEL.md` — entidades y relaciones.
