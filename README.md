# dart_frog_backend_cosechapro

**CosechaPro** — REST + WebSocket API for a Guatemalan coffee-cooperative
platform. Producers deliver coffee at the weighing station, an operator
captures kilos / humidity / quality, the system computes the liquidation
against the live international price, and a manager sees everything on a
Flutter dashboard.

This repository is the **Dart Frog backend** (REST + WebSocket + SQLite +
JWT auth + Prometheus metrics). The companion Flutter web/mobile client
lives in its own repository (`flutter_frontend_cosechapro`).

---

## What this service demonstrates

| Topic | Detail |
|---|---|
| Dart-only stack | Server in Dart Frog, models shared via a path-dependency `cosechapro_models` package, same types compile-checked on backend and Flutter client |
| HTTP routing | File-system routes (`routes/auth/login.dart`, `routes/productores/[id]/index.dart`, etc.) with middleware chain (correlation id, metrics, CORS, domain error mapping) |
| WebSocket | `routes/precio/ws.dart` streams live market price ticks to connected clients (manager dashboard subscribes) |
| Auth | HS256 JWT issued at `/auth/login`, verified at `_middleware.dart`; demo users hard-coded for the showcase (production would swap to a `users` table with bcrypt) |
| Data layer | SQLite with hand-written prepared statements through `package:sqlite3`. No ORM — the SQL stays readable and the schema is explicit |
| Decimal money | `package:decimal` in domain types for kilos, humidity, prices. Persisted as TEXT to preserve precision (the Flutter shared models do the same) |
| Domain errors | Sealed hierarchy in `domain_error.dart`; the middleware translates `ValidationFailed`, `NotFound`, `InvalidCredentials`, etc. into stable JSON shapes with codes |
| Observability | `prometheus_client` registered at `/metrics`; HTTP histogram by route + method + status; `/health/live` + `/health/ready` for K8s-style probes |
| Resilience | Bulk delivery insert wrapped in a single transaction; WebSocket has heartbeat + graceful shutdown |
| Deployment | Multi-stage Dockerfile compiles a standalone Dart binary (~10MB), final image runs as non-root user with `libsqlite3-0` |

---

## Stack

- **Dart** 3.5+
- **Dart Frog** 1.x (file-system routing on top of Shelf)
- **package:sqlite3** with explicit prepared statements
- **dart_jsonwebtoken** for HS256 JWT
- **dart_frog_web_socket** for the live price feed
- **prometheus_client** for metrics
- **package:decimal** for currency / weight math
- **Docker** multi-stage: `dart:stable` to compile → `debian:bookworm-slim` to run

---

## Project layout

```
.
├── backend/                  Dart Frog service
│   ├── routes/               File-system routes
│   │   ├── auth/login.dart
│   │   ├── productores/      list + create + by id + anticipos + entregas
│   │   ├── fincas/
│   │   ├── entregas/
│   │   ├── liquidaciones/
│   │   ├── dashboard/stats.dart
│   │   ├── reportes/cosecha_csv.dart
│   │   ├── precio/ws.dart    WebSocket price feed
│   │   ├── health/{live,ready}.dart
│   │   ├── metrics.dart
│   │   └── _middleware.dart
│   ├── lib/
│   │   ├── db.dart           sqlite3 wiring + schema bootstrap
│   │   ├── domain_error.dart sealed errors
│   │   ├── correlation.dart  request id middleware
│   │   ├── observability/    Prometheus metrics
│   │   ├── repositories/     producer, farm, delivery, liquidation, advance
│   │   ├── seeds/demo_seeds.dart
│   │   └── ...
│   ├── Dockerfile            multi-stage: AOT compile -> slim runtime
│   ├── pubspec.yaml
│   └── .env.example
├── packages/
│   └── cosechapro_models/    Shared types (used by both backend and Flutter)
├── observability/
│   └── prometheus.yml        Sample Prometheus scrape config
├── docs/                     Business rules + domain model + demo script
└── docker-compose.yml        Backend + (optional) Prometheus
```

The `packages/cosechapro_models/` package is path-depended from both this
repo's `backend/pubspec.yaml` and the Flutter client. Shared types compile
once and are checked against the backend's JSON shapes at request time.

---

## Requirements

- **Docker Desktop** (the easiest way)
- OR native:
  - Dart 3.5+ SDK
  - `dart_frog_cli` (`dart pub global activate dart_frog_cli`)

---

## Quick start (Docker)

```bash
docker compose up -d --build backend
```

The image build downloads the Dart SDK and compiles the binary; first run
takes ~3-5 minutes. Rebuilds are sub-30s thanks to the cache mounts.

| URL | Purpose |
|---|---|
| http://localhost:8080/ | Root (returns a "CosechaPro API" descriptor) |
| http://localhost:8080/health/live | Liveness |
| http://localhost:8080/health/ready | Readiness (boots SQLite + reads users) |
| http://localhost:8080/metrics | Prometheus |
| ws://localhost:8080/precio/ws | Live price WebSocket |

To bring up Prometheus too (optional, scrapes the API):

```bash
docker compose --profile observability up -d
```

---

## Demo credentials

The seeder (`lib/seeds/demo_seeds.dart`) populates 3 users + 3 producers +
3 farms + sample deliveries the first time the SQLite file is created.

| Email | Password | Role |
|---|---|---|
| `gerente@cosecha.gt` | `demo123` | manager |
| `basculista@cosecha.gt` | `demo123` | weigher |
| `productor@cosecha.gt` | `demo123` | producer |

Credentials are validated against a hard-coded `_demoUsers` list in
`routes/auth/login.dart` — production would query the `users` table with
bcrypt.

---

## Endpoints

| Method | Path | Auth | Purpose |
|---|---|---|---|
| `POST` | `/auth/login` | none | Returns JWT + user metadata |
| `GET`  | `/dashboard/stats` | Bearer | KPIs + last 7 days of harvest |
| `GET`  | `/productores` | Bearer | List producers (optional `?status=`) |
| `POST` | `/productores` | Bearer | Create producer |
| `GET`  | `/productores/{id}` | Bearer | Single producer |
| `GET`  | `/productores/{id}/entregas` | Bearer | Producer deliveries |
| `GET`  | `/productores/{id}/anticipos` | Bearer | Producer advances |
| `GET`  | `/fincas` | Bearer | List farms |
| `GET`  | `/entregas` | Bearer | All deliveries (admin) |
| `POST` | `/entregas` | Bearer | New delivery (batched ingest) |
| `GET`  | `/liquidaciones` | Bearer | Pending liquidations |
| `POST` | `/liquidaciones` | Bearer | Compute + persist a liquidation |
| `GET`  | `/reportes/cosecha_csv` | Bearer | Downloadable CSV |
| `GET`  | `/precio/ws` | Bearer (query token) | WebSocket price feed |
| `GET`  | `/health/{live,ready}` | none | Probes |
| `GET`  | `/metrics` | none | Prometheus |

---

## Stable error codes

All non-2xx responses follow this shape:

```json
{ "code": "VALIDATION_FAILED", "message": "Email requerido.", "requestId": "abc123..." }
```

| HTTP | code | When |
|---|---|---|
| 400 | `VALIDATION_FAILED` | Body / query failed validation |
| 401 | `INVALID_CREDENTIALS` | Login failed |
| 401 | `TOKEN_REQUIRED` / `TOKEN_INVALID` | Missing or bad JWT |
| 404 | `NOT_FOUND` | Resource missing |
| 409 | `CONFLICT` | Concurrency / uniqueness |
| 500 | `INTERNAL` | Anything else |

---

## Configuration

| Var | Default | Purpose |
|---|---|---|
| `DART_FROG_PORT` | `8080` | Bind port |
| `JWT_SECRET` | (required, ≥32 chars) | HS256 signing key |
| `SHUTDOWN_TIMEOUT_SECONDS` | `20` | Drain window for in-flight requests + WS |

The SQLite file is persisted under `/app/data/cosechapro.db` inside the
container (mount a volume to preserve it).

---

## Tests

```bash
cd backend
dart test
```

Covers domain validators, the JWT layer, and the bulk-delivery insert path
with an in-memory SQLite instance.

---

## Companion Flutter client

`flutter_frontend_cosechapro` (separate repository) consumes this API. It
runs on Flutter Web, Android, and iOS — same code, same `cosechapro_models`
shared package.

---

## License

MIT — see `LICENSE`.

## Author

Paulo Andrade
