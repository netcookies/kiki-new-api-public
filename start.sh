#!/bin/sh
mkdir -p /tmp/nginx /data/logs
chmod 777 /tmp/nginx /data/logs
: > /tmp/app.log
chmod 644 /tmp/app.log
exec >>/tmp/app.log 2>&1
echo "boot $(date -u +%FT%TZ)"
HP=$(printf %s "$SQL_DSN" | sed -E 's#^[a-zA-Z]+://[^@]*@([^/?]+).*#\1#')
HOST=${HP%:*}; PORT=${HP##*:}
case "$HOST" in *pooler.supabase.com) echo "dsn-host-type=pooler port=$PORT";; db.*.supabase.co) echo "dsn-host-type=direct port=$PORT";; *) echo "dsn-host-type=other port=$PORT";; esac
for P in 443 6543 5432; do echo "tcp-db-$P:"; timeout 8 nc -vz -w 5 "$HOST" "$P"; echo "tcp-db-$P-exit=$?"; done
(while true; do echo "starting-new-api $(date -u +%FT%TZ)"; PORT=3001 /new-api 2>&1 | sed -u -E 's#(postgres(ql)?://)[^[:space:]]+#\1REDACTED#g; s#(password=)[^[:space:]]+#\1REDACTED#g'; echo "new-api-exited"; sleep 3; done) &
exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'
