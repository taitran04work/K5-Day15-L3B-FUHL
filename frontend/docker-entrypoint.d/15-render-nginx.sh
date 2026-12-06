#!/bin/sh
set -eu

export PORT="${PORT:-80}"
API_UPSTREAM="${API_UPSTREAM:-http://api:8080}"
export API_UPSTREAM="${API_UPSTREAM%/}"

if [ -z "${NGINX_RESOLVER:-}" ]; then
  NS=$(awk '/^nameserver/{print $2; exit}' /etc/resolv.conf 2>/dev/null || true)
  if [ -n "$NS" ]; then
    case "$NS" in
      *:*) NS="[$NS]" ;;
    esac
    export NGINX_RESOLVER="$NS"
  else
    export NGINX_RESOLVER="127.0.0.11"
  fi
fi

envsubst '${PORT} ${API_UPSTREAM} ${NGINX_RESOLVER}' \
  < /etc/nginx/default.conf.template \
  > /etc/nginx/conf.d/default.conf
