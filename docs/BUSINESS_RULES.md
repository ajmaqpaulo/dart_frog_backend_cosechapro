# 📐 CosechaPro — Reglas de negocio

> Fórmulas, tablas, transiciones de estado y validaciones. Es la fuente de verdad para la capa `domain/`. Cada regla acá tiene su test unitario obligatorio en `cosechapro/test/` (ver [PLAN §5](../PLAN.md)).

---

## §1 — Cálculo de liquidación (la fórmula central)

```
neto_gtq = (peso_total_kg / 46) × precio_base_qq_gtq × factor_calidad_avg × factor_humedad_avg − anticipos_total_gtq
```

Notas:
- **1 quintal (qq) = 46 kg** (estándar del café guatemalteco).
- `precio_base_qq_gtq` = `MarketPrice.priceUsdPerQuintal × exchangeRateUsdGtq` al momento de generar la liquidación.
- `factor_calidad_avg` y `factor_humedad_avg` se calculan **ponderados por peso** sobre las entregas del período.

### Ejemplo numérico (para test unitario)

Entradas:
- 3 entregas de un productor:
  - Entrega A: 50 kg, calidad SHB (×1.10), humedad 11.5% (×1.00)
  - Entrega B: 40 kg, calidad HB (×1.05), humedad 13.5% (×0.95)
  - Entrega C: 30 kg, calidad STANDARD (×0.90), humedad 14.5% (×0.85)
- Precio mercado: USD 220/qq, TC 7.80 → precio_base_qq_gtq = **GTQ 1,716.00/qq**
- Anticipo previo: GTQ 800

Cálculo:
- Peso total: 120 kg = 120 / 46 = **2.6087 qq**
- Factor calidad ponderado: (50×1.10 + 40×1.05 + 30×0.90) / 120 = (55 + 42 + 27) / 120 = **1.0333**
- Factor humedad ponderado: (50×1.00 + 40×0.95 + 30×0.85) / 120 = (50 + 38 + 25.5) / 120 = **0.9458**
- Bruto: 2.6087 × 1,716.00 × 1.0333 × 0.9458 = **GTQ 4,375.17**
- Neto: 4,375.17 − 800 = **GTQ 3,575.17**

> **Importante**: las entregas con humedad > 18% se EXCLUYEN del cálculo (no contribuyen ni con peso ni con factores). Si TODAS las entregas son rechazadas, el neto es directamente `-anticipos_total_gtq`. Ver test `calculateLiquidation entrega rechazada mezclada con buena` en `packages/cosechapro_models/test/`.

(Validar el test con esta tabla; cualquier divergencia se ajusta acá primero.)

---

## §2 — Tabla de descuento por humedad

| Humedad (%) | Factor | Descripción |
|---|---|---|
| ≤ 12.0 | 1.00 | Óptima, sin descuento |
| 12.1 – 13.0 | 1.00 | Aún óptima |
| 13.1 – 14.0 | 0.95 | Aceptable, leve descuento |
| 14.1 – 15.0 | 0.85 | Penalizada |
| 15.1 – 18.0 | 0.70 | Fuerte penalización |
| > 18.0 | **RECHAZAR** | No se recibe; se anota como entrega rechazada |

Implementación: función pura `humidityFactor(Decimal humidity) → Decimal | RejectionReason`.

---

## §3 — Multiplicador de calidad

Ya en [DOMAIN_MODEL.md §enum CoffeeQuality](./DOMAIN_MODEL.md#coffeequality-grados-de-calidad-guatemaltecos), pero recordar:

| Calidad | Multiplicador |
|---|---|
| SHB | 1.10 |
| HB | 1.05 |
| EPW | 1.08 |
| PW | 1.00 |
| SH | 1.00 |
| STANDARD | 0.90 |

Función pura: `qualityMultiplier(CoffeeQuality q) → Decimal`.

---

## §4 — Estados de productor y transiciones

```
                ┌──────────┐
                │ ACTIVO   │ ◄──────────────┐
                └──┬───┬───┘                │
                   │   │                    │ (manager whitelist)
        anticipo  │   │ entregas             │
        > valor   │   │ aprobadas        ┌───┴────┐
                   │   └────────────►   │ EN_DEUDA│
                   │                     └───┬────┘
                   │                         │
        liquidacion final cubre deuda        │
                   ▼                         │
                ┌──────────┐                 │
                │ INACTIVO │ ◄───────────────┘
                └──────────┘                 │
                                             │
        fraude/incumplimiento                │
                   ▼                         │
                ┌──────────────┐             │
                │ BLACKLISTED  │             │
                └──────────────┘             │
                  (manual reactivación)──────┘
```

### Reglas de transición

| Origen | Destino | Disparador |
|---|---|---|
| `ACTIVO` | `EN_DEUDA` | Anticipo otorgado supera valor estimado de cosecha actual del productor |
| `EN_DEUDA` | `ACTIVO` | Liquidación final del ciclo cubre la deuda (`netAmountGtq >= 0`) |
| `ACTIVO` / `EN_DEUDA` | `BLACKLISTED` | Acción manual del gerente con motivo escrito obligatorio |
| `BLACKLISTED` | `ACTIVO` | Acción manual del gerente (re-incorporación) |
| `ACTIVO` | `INACTIVO` | Acción manual o auto si 12 meses sin entregas |
| `INACTIVO` | `ACTIVO` | Primera nueva entrega registrada |

**Reglas NO permitidas**:
- `BLACKLISTED → EN_DEUDA` (saltar a ACTIVO primero).
- `INACTIVO → EN_DEUDA` (saltar a ACTIVO primero).

Implementación: enum + función `canTransition(from, to)` + función `applyTransition(producer, event)`.

---

## §5 — Validación de DPI guatemalteco

El DPI (Documento Personal de Identificación) tiene exactamente **13 dígitos**:
- **Posiciones 1-8**: número correlativo único.
- **Posición 9**: dígito verificador (calculado por módulo 11).
- **Posiciones 10-11**: código del municipio de nacimiento.
- **Posiciones 12-13**: código del departamento (01-22).

### Algoritmo del dígito verificador
1. Tomar las 8 primeras posiciones como dígitos: `d1, d2, ..., d8`.
2. Multiplicar cada uno por su peso ascendente: `s = d1*2 + d2*3 + d3*4 + ... + d8*9`.
3. `r = s mod 11`.
4. Si `r == 10`, DPI inválido (no debería existir, RENAP los descarta).
5. Si no, `r` debe ser igual al dígito de posición 9.

### Validaciones adicionales
- Departamento (pos 12-13) debe estar entre `01` y `22` (Guatemala tiene 22 departamentos).
- Solo se acepta sin guiones ni espacios al guardar; en UI mostrar formateado: `XXXX XXXXX XXXX`.

### Caso especial: productor sin DPI
Si `producer.dpi == null`:
- Marcar `producer.requiresKyc = true`.
- Mostrar badge "Falta DPI" en lista.
- **Bloquear** generación de liquidación con monto > GTQ 5,000 (límite arbitrario para forzar regularización).
- Dashboard del gerente muestra contador "N productores sin DPI".

---

## §6 — Validación de entregas

| Campo | Regla |
|---|---|
| `weightKg` | `> 0` y `<= 1000` (entregas mayores son sospechosas, alertar) |
| `humidityPercent` | `>= 5` y `<= 25` (fuera de rango = sensor probablemente mal) |
| `humidityPercent > 18` | **Rechazar entrega**, no permitir guardar como activa |
| `quality` | requerido, no permitir null |
| `farmId` | debe pertenecer al `producerId` de la entrega |
| `capturedAt` | no puede ser futuro (`<= now()`) ni > 7 días en el pasado |

---

## §7 — Política de anticipos

- Anticipo máximo por solicitud: **GTQ 5,000** (configurable en backend).
- Anticipos acumulados pendientes no pueden superar el **80% del valor estimado de la cosecha actual** (`estimatedCurrentSeasonValue`).
- Si superan ese umbral → productor pasa a `EN_DEUDA` automáticamente.
- En estado `EN_DEUDA` no se aprueban nuevos anticipos hasta liquidación.

---

## §8 — Política de redondeo

Todos los cálculos internos en `Decimal` con precisión libre, redondeando **solo al mostrar o guardar**:

| Magnitud | Decimales | Modo |
|---|---|---|
| Pesos (kg) | 2 | half-up |
| Humedad (%) | 2 | half-up |
| Factores | 4 | half-up |
| Moneda (GTQ, USD) | 2 | half-even (bankers) |
| Tipo de cambio | 4 | half-up |
| Precio por libra | 4 | half-up |

**Prohibido `double` para dinero.** Ver [PLAN §18](../PLAN.md#18-zonas-horarias-y-moneda).

---

## §9 — Ciclo de cosecha (estados temporales)

| Fase | Meses GT | Características |
|---|---|---|
| **PRE_COSECHA** | abril – septiembre | Mantenimiento finca, anticipos para insumos |
| **COSECHA_PICO** | octubre – febrero | Mayor volumen de entregas, factor calidad estricto |
| **POST_COSECHA** | marzo | Liquidaciones finales del ciclo |

Implementación: función `currentHarvestPhase(DateTime now) → HarvestPhase`. UI del dashboard muestra fase activa con color distinto.

---

## §10 — Política de sincronización offline (Drift)

(Detalle técnico en [PLAN §7](../PLAN.md#7-offline-first-con-drift-detalle).)

Reglas de negocio del sync:
- **Idempotencia obligatoria**: server acepta entregas con `localId` y dedupea por ese UUID.
- **Conflict resolution**: last-write-wins por `capturedAt` (timestamp cliente).
- **Reintentos**: 5 intentos exponenciales (1s, 2s, 4s, 8s, 16s) antes de marcar `FAILED`.
- **Entregas FAILED** generan alerta visible en pantalla principal del basculista.
- **Entregas con conflicto de validación** (ej. server detectó humedad > 18%): se marcan `FAILED` con mensaje legible para el basculista.

---

## §11 — Política de precio del café

- **Fuente "real"**: API ICE Coffee C (requiere API key, fuera de Fase 1).
- **Fuente Fase 1**: mock server propio que emite cada 5s un precio variando ±0.5% sobre base de **USD 220/qq**.
- TC USD/GTQ: hardcoded a **7.80** en Fase 1 (en producción, API Banco de Guatemala).
- **Precio que se usa en liquidación**: snapshot del último `MarketPrice` recibido antes de `generatedAt`. **No se recalcula** si llega un precio nuevo después.

---

## §12 — Reglas que NO modelamos en Fase 1

(Listar es importante para que el reviewer vea que se pensaron y se decidió posponer.)

- IVA sobre liquidación (en Guatemala, productor agropecuario está exento bajo cierto umbral).
- Retención de ISR para productores grandes.
- Reportes oficiales Anacafé (formato específico, requiere acceso a sistema Anacafé).
- Trazabilidad lote a lote (certificaciones orgánico/comercio justo).
- Multi-cooperativa (hardcoded a `cooperativeId = 1`).
- Auditoría de cambios (`audit_log` por entidad).

Cada uno tiene su entrada en `README.md` sección "Limitaciones conocidas" para Sem 4.
