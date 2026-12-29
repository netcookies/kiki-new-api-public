FROM calciumion/new-api:latest AS src
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata socat && mkdir -p /data/logs && chmod -R 777 /data
COPY --from=src /new-api /new-api
WORKDIR /data
EXPOSE 3000
ENTRYPOINT ["sh","-c","socat TCP-LISTEN:3000,fork,reuseaddr TCP:127.0.0.1:3001 & PORT=3001 exec /new-api"]
