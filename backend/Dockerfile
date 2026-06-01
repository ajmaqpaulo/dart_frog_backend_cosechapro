# syntax=docker/dockerfile:1.7
# ── Build stage ───────────────────────────────────────────────────────
# Dart Frog necesita `dart_frog build` para generar el `build/bin/server.dart`
# auto-generado a partir de las rutas. Lo hacemos en una capa intermedia
# y solo copiamos el binario al runtime para mantener la imagen pequena.
FROM dart:stable AS build
WORKDIR /app

# Copiar el package compartido primero asi el path-dep de pubspec resuelve.
COPY packages/cosechapro_models ./packages/cosechapro_models
COPY backend ./backend

WORKDIR /app/backend

# Cache de pub get reusable entre rebuilds incrementales.
RUN --mount=type=cache,target=/root/.pub-cache \
    dart pub get

# Activar dart_frog_cli para poder hacer build sin instalarlo global en runtime.
RUN --mount=type=cache,target=/root/.pub-cache \
    dart pub global activate dart_frog_cli

# Genera build/bin/server.dart con las rutas resueltas.
RUN --mount=type=cache,target=/root/.pub-cache \
    /root/.pub-cache/bin/dart_frog build

# Compilar el binario standalone (~10MB sin necesidad de Dart runtime en final).
RUN --mount=type=cache,target=/root/.pub-cache \
    dart compile exe build/bin/server.dart -o /app/server

# ── Runtime stage ─────────────────────────────────────────────────────
FROM debian:bookworm-slim AS runtime
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates wget libsqlite3-0 \
 && ln -s /usr/lib/x86_64-linux-gnu/libsqlite3.so.0 /usr/lib/x86_64-linux-gnu/libsqlite3.so \
 && rm -rf /var/lib/apt/lists/* \
 && groupadd --system --gid 10001 app \
 && useradd  --system --uid 10001 --gid app --no-create-home --shell /usr/sbin/nologin app

WORKDIR /app
COPY --from=build /app/server /app/server

ENV DART_FROG_PORT=8080 \
    JWT_SECRET="" \
    SHUTDOWN_TIMEOUT_SECONDS=20

USER 10001
EXPOSE 8080

HEALTHCHECK --interval=15s --timeout=3s --retries=20 --start-period=10s \
    CMD wget --quiet --tries=1 --spider http://127.0.0.1:8080/health/ready || exit 1

ENTRYPOINT ["/app/server"]
