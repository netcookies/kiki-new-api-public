FROM calciumion/new-api:latest AS src
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata nginx && mkdir -p /data/logs /tmp/nginx && chmod -R 777 /data /tmp/nginx /var/lib/nginx /var/log/nginx
COPY --from=src /new-api /new-api
COPY nginx.conf /etc/nginx/nginx.conf
WORKDIR /data
EXPOSE 3000
ENTRYPOINT ["sh","-c","mkdir -p /tmp/nginx /data/logs && chmod 777 /tmp/nginx /data/logs; PORT=3001 /new-api & exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'"]
