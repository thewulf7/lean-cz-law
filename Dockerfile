FROM rust:1.96 AS builder
WORKDIR /build

COPY tools/zurnalka-api/Cargo.toml ./tools/zurnalka-api/Cargo.toml
COPY tools/zurnalka-api/migrations ./tools/zurnalka-api/migrations
COPY tools/zurnalka-api/src ./tools/zurnalka-api/src

WORKDIR /build/tools/zurnalka-api
RUN cargo build --release

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /build/tools/zurnalka-api/target/release/zurnalka-api /usr/local/bin/zurnalka-api
COPY results/ /srv/

ENV ZURNALKA_STATIC_DIR=/srv
ENV ZURNALKA_DB_PATH=/data/zurnalka.db
ENV ZURNALKA_LISTEN_ADDR=0.0.0.0:8080

VOLUME /data
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD curl -fsS http://127.0.0.1:8080/healthz >/dev/null || exit 1

CMD ["zurnalka-api"]
