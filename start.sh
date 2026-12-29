#!/bin/sh
mkdir -p /tmp/nginx /data/logs
chmod 777 /tmp/nginx /data/logs
(while true; do PORT=3001 /new-api; sleep 3; done) &
exec nginx -c /etc/nginx/nginx.conf -g 'daemon off;'





