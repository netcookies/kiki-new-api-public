FROM calciumion/new-api:latest AS src
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata && mkdir -p /data/logs && chmod -R 777 /data
COPY --from=src /new-api /new-api
WORKDIR /data
EXPOSE 3000
ENTRYPOINT ["/new-api"]







