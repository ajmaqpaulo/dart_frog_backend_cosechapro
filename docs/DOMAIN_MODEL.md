# 🧬 CosechaPro — Modelo de dominio

> Entidades, relaciones, enums y campos del negocio cafetalero. Es la fuente de verdad para los modelos en `packages/cosechapro_models/`. Cuando hay duda entre nombrar algo en español o inglés, **identificador en inglés, comentario en español**.

---

## Diagrama de relaciones

```mermaid
erDiagram
    USER ||--o{ DELIVERY : "captures (basculista)"
    USER ||--o{ LIQUIDATION : "generates (gerente)"
    PRODUCER ||--o{ FARM : "owns"
    PRODUCER ||--o{ DELIVERY : "delivers"
    PRODUCER ||--o{ ADVANCE : "receives"
    FARM ||--o{ DELIVERY : "origin of"
    DELIVERY }o--|| LIQUIDATION : "settled in"
    ADVANCE }o--o| LIQUIDATION : "deducted from"
    MARKET_PRICE ||..|| LIQUIDATION : "base price source"
```

---

## Entidades

### Producer (`Productor`)
El cafetalero que entrega su cosecha a la cooperativa.

| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int` | PK autoincremental backend |
| `fullName` | `String` | "Don Aurelio Cux" |
| `dpi` | `String?` | 13 dígitos. Nullable (caso productor sin DPI vigente — ver [BUSINESS_RULES §5](./BUSINESS_RULES.md)) |
| `requiresKyc` | `bool` | `true` si falta DPI o documentación |
| `phone` | `String?` | Formato GT: `+502 XXXX XXXX` |
| `community` | `String?` | "Aldea Concepción Chiquirichapa" |
| `status` | `ProducerStatus` | enum, ver abajo |
| `joinedAt` | `DateTime` | UTC |
| `farms` | `List<Farm>` | relación, lazy |

### Farm (`Finca`)
Unidad productiva del productor. Un productor puede tener varias fincas.

| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int` | PK |
| `producerId` | `int` | FK |
| `name` | `String` | "Finca La Esperanza" |
| `latitude` | `double` | Para mapa, WGS84 |
| `longitude` | `double` | |
| `hectares` | `double` | área productiva |
| `altitudeMeters` | `int?` | importante para calidad SHB (>1200m) |
| `varieties` | `List<CoffeeVariety>` | enum, ver abajo |
| `region` | `Region` | enum departamento productor |

### Delivery (`Entrega`)
El acto físico de llevar café a la báscula. Es el corazón del flujo.

| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int?` | PK backend, null si todavía no sincronizada |
| `localId` | `String` | UUID generado en cliente para idempotencia |
| `producerId` | `int` | FK |
| `farmId` | `int` | FK (origen del café) |
| `basculistaId` | `int` | FK (User con rol BASCULISTA) |
| `weightKg` | `Decimal` | peso bruto en kilos, 2 decimales |
| `humidityPercent` | `Decimal` | % humedad, 2 decimales |
| `quality` | `CoffeeQuality` | enum, ver abajo |
| `varietyDeclared` | `CoffeeVariety` | qué variedad dice el productor |
| `capturedAt` | `DateTime` | UTC, timestamp del cliente |
| `syncStatus` | `SyncStatus` | enum local only, no se manda al server |
| `photoLocalPath` | `String?` | foto de la báscula (evidencia) |
| `ocrRawText` | `String?` | si peso vino por OCR, guardar texto crudo |
| `liquidationId` | `int?` | FK a Liquidation cuando se cierra ciclo |

### Liquidation (`Liquidación`)
Cierre de período: agrupa entregas y anticipos del productor en un rango de fechas y calcula el neto a pagar.

| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int` | PK |
| `producerId` | `int` | FK |
| `periodStart` | `DateTime` | UTC, inclusivo |
| `periodEnd` | `DateTime` | UTC, inclusivo |
| `basePriceUsdPerQuintal` | `Decimal` | precio referencia ICE Coffee C al momento de generar |
| `exchangeRateUsdGtq` | `Decimal` | TC del día |
| `totalWeightKg` | `Decimal` | suma de entregas |
| `qualityFactorAvg` | `Decimal` | promedio ponderado por peso |
| `humidityFactorAvg` | `Decimal` | promedio ponderado por peso |
| `grossAmountGtq` | `Decimal` | antes de anticipos |
| `advancesDeductedGtq` | `Decimal` | total anticipos descontados |
| `netAmountGtq` | `Decimal` | a pagar al productor |
| `status` | `LiquidationStatus` | enum (DRAFT, ISSUED, PAID, VOIDED) |
| `generatedAt` | `DateTime` | UTC |
| `generatedByUserId` | `int` | FK (gerente que la firmó) |
| `pdfPath` | `String?` | path al comprobante generado |
| `deliveries` | `List<Delivery>` | relación |
| `advances` | `List<Advance>` | relación |

### Advance (`Anticipo`)
Dinero que el productor recibe antes de la liquidación final.

| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int` | PK |
| `producerId` | `int` | FK |
| `amountGtq` | `Decimal` | siempre positivo |
| `givenAt` | `DateTime` | UTC |
| `reason` | `String?` | "Compra de fertilizante", "Emergencia familiar" |
| `liquidationId` | `int?` | FK cuando se descuenta en una liquidación |
| `status` | `AdvanceStatus` | enum (PENDING, DEDUCTED, FORGIVEN) |

### MarketPrice (`PrecioMercado`)
Snapshot del precio ICE Coffee C. El backend emite por WebSocket.

| Campo | Tipo | Notas |
|---|---|---|
| `timestamp` | `DateTime` | UTC |
| `priceUsdPerPound` | `Decimal` | precio en USD por libra (formato ICE) |
| `priceUsdPerQuintal` | `Decimal` | conversión a quintal (1 qq = 100 lb) |
| `priceGtqPerQuintal` | `Decimal` | a moneda local |
| `exchangeRateUsdGtq` | `Decimal` | TC usado |
| `source` | `String` | `"ICE"`, `"MOCK"`, etc. |

### User (`Usuario`)
| Campo | Tipo | Notas |
|---|---|---|
| `id` | `int` | PK |
| `fullName` | `String` | |
| `email` | `String` | login |
| `role` | `UserRole` | enum |
| `phone` | `String?` | |
| `cooperativeId` | `int` | multi-tenant futuro; en Fase 1 hardcoded a 1 |

---

## Enums

### `ProducerStatus`
| Valor | Significado |
|---|---|
| `ACTIVO` | Operativo, puede entregar y recibir anticipos |
| `EN_DEUDA` | Anticipos > valor estimado cosecha actual. Puede entregar; no recibe más anticipos |
| `BLACKLISTED` | Fraude/incumplimiento serio. No puede entregar |
| `INACTIVO` | Voluntariamente fuera del ciclo (jubilación, salud, etc.) |

Transiciones permitidas: ver [BUSINESS_RULES §4](./BUSINESS_RULES.md).

### `CoffeeQuality` (grados de calidad guatemaltecos)
| Valor | Nombre completo | Multiplicador base |
|---|---|---|
| `SHB` | Strictly Hard Bean (>1370m) | 1.10 |
| `HB` | Hard Bean (1220-1370m) | 1.05 |
| `SH` | Semi-Hard (1067-1220m) | 1.00 |
| `EPW` | Extra Prime Washed | 1.08 |
| `PW` | Prime Washed | 1.00 |
| `STANDARD` | Estándar | 0.90 |

### `CoffeeVariety`
| Valor | Notas |
|---|---|
| `BOURBON` | Variedad histórica guatemalteca |
| `CATURRA` | Común en Antigua |
| `CATUAI` | |
| `TYPICA` | |
| `PACHE` | Mutación guatemalteca |
| `CATIMOR` | Resistente a roya |
| `MARSELLESA` | |
| `OTHER` | Free-text en campo separado |

### `Region` (departamentos cafetaleros principales)
`HUEHUETENANGO`, `ANTIGUA`, `ATITLAN`, `COBAN`, `SAN_MARCOS`, `FRAIJANES`, `NUEVO_ORIENTE`, `ACATENANGO`. (Las 8 regiones de Anacafé.)

### `SyncStatus` (solo cliente, Drift)
`PENDING`, `SYNCING`, `SYNCED`, `FAILED`.

### `LiquidationStatus`
`DRAFT` (en cálculo) → `ISSUED` (firmada por gerente, PDF generado) → `PAID` (pago confirmado) o `VOIDED` (anulada).

### `AdvanceStatus`
`PENDING` (otorgado, no descontado) → `DEDUCTED` (aplicado a liquidación) o `FORGIVEN` (perdonado por gerente).

### `UserRole`
`GERENTE`, `BASCULISTA`, `PRODUCTOR`, `ADMIN` (super-admin futuro).

---

## Invariantes (las reglas las define BUSINESS_RULES, acá solo las nombramos)

- Una `Delivery` con `weightKg <= 0` es inválida.
- Una `Delivery` no puede pertenecer a una `Farm` cuyo `producerId` no coincida con el `producerId` de la entrega.
- Una `Liquidation.netAmountGtq` puede ser negativa si `advancesDeductedGtq > grossAmountGtq`. En ese caso el productor pasa a estado `EN_DEUDA` automáticamente.
- Una `Liquidation` con status `PAID` o `VOIDED` es inmutable.
- Una `Advance` con status `DEDUCTED` solo puede asociarse a una `Liquidation`, no a varias.

---

## Datos derivados (no se guardan, se calculan)

- `Producer.totalAdvancesPending` = suma `Advance.amountGtq where status = PENDING and producerId = X`.
- `Producer.estimatedCurrentSeasonValue` = suma `Delivery.weightKg * currentBasePriceGtq` del ciclo actual.
- `Farm.totalProducedKgThisSeason` = suma `Delivery.weightKg` con `farmId = X` y `capturedAt` en ciclo actual.
