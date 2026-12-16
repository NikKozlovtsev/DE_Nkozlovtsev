#!/usr/bin/env bash
set -euo pipefail

url=http://localhost:8082
for _ in {1..20}; do
    if health=$(curl -fsS --max-time 10 -w '\nHTTP %{http_code}\n' "$url/router/api/v1/system/health") &&
       ui=$(curl -fsS --max-time 10 -o /dev/null -w '%{http_code}' "$url/ui/") &&
       [[ $health == *"HTTP 200" && $ui == 200 ]]; then
        printf '%s\nUI HTTP %s\n' "$health" "$ui"
        exit 0
    fi
    sleep 30
done
echo "Стенд не готов. Проверьте docker compose logs." >&2
exit 1
