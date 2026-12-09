FROM caddy:2-alpine

COPY Caddyfile /etc/caddy/Caddyfile
COPY results/ /srv/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/healthz >/dev/null 2>&1 || exit 1
