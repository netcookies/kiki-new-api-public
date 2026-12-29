#!/bin/sh
mkdir -p /tmp/nginx /data/logs
chmod 777 /tmp/nginx /data/logs
: > /tmp/app.log
chmod 644 /tmp/app.log
exec >>/tmp/app.log 2>&1
echo "boot $(date -u +%FT%TZ)"
uname -a
cat /etc/resolv.conf
HP=$(printf %s "$SQL_DSN" | sed -E 's#^[a-zA-Z]+://[^@]*@([^/?]+).*#\1#')
HOST=${HP%:*}; PORT=${HP##*:}
case "$HOST" in *pooler.supabase.com) echo "dsn-host-type=pooler port=$PORT";; db.*.supabase.co) echo "dsn-host-type=direct port=$PORT";; *) echo "dsn-host-type=other port=$PORT";; esac
echo "dns-example:"; timeout 8 getent ahosts example.com; echo "dns-example-exit=$?"
echo "dns-db:"; timeout 8 getent ahosts "$HOST"; echo "dns-db-exit=$?"
echo "tcp-example:"; timeout 8 nc -vz -w 5 example.com 443; echo "tcp-example-exit=$?"
echo "tcp-db:"; timeout 8 nc -vz -w 5 "$HOST" "$PORT"; echo "tcp-db-exit=$?"
(while true; do echo "starting-new-api $(date -u +%FT%TZ)"; PORT=3001 /new-api 2>&1 | sed -u -E 's#(postgres(ql)?://)[^[:space:]]+#\1REDACTED#g; s#(password=)[^[:space:]]+#\1REDACTED#g'; echo "new-api-exited"; sleep 3; done) &
exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'
