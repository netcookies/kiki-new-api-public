FROM calciumion/new-api:latest AS src
FROM caddy:2-alpine AS caddy
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata && mkdir -p /data/logs && chmod -R 777 /data
COPY --from=src /new-api /new-api
COPY --from=caddy /usr/bin/caddy /usr/bin/caddy
COPY Caddyfile /etc/caddy/Caddyfile
WORKDIR /data
EXPOSE 3000
ENTRYPOINT ["sh","-c","PORT=3001 /new-api & exec caddy run --config /etc/caddy/Caddyfile --adapter caddyfile"]
