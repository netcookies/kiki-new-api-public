FROM calciumion/new-api:latest AS src
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates tzdata nginx && rm -rf /var/lib/apt/lists/* && mkdir -p /data/logs /tmp/nginx && chmod -R 777 /data /tmp/nginx /var/lib/nginx /var/log/nginx
COPY --from=src /new-api /new-api
COPY nginx.conf /etc/nginx/nginx.conf
WORKDIR /data
EXPOSE 3000
ENTRYPOINT ["sh","-c","mkdir -p /tmp/nginx /data/logs && chmod 777 /tmp/nginx /data/logs; : > /tmp/app.log; chmod 644 /tmp/app.log; uname -a >> /tmp/app.log 2>&1; ls -l /new-api >> /tmp/app.log 2>&1; (while true; do echo starting-new-api >> /tmp/app.log; PORT=3001 /new-api 2>&1 | sed -u -E 's#(postgres(ql)?://)[^[:space:]]+#\\1REDACTED#g; s#(password=)[^[:space:]]+#\\1REDACTED#g' >> /tmp/app.log; echo new-api-exited >> /tmp/app.log; sleep 3; done) & exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'"]
