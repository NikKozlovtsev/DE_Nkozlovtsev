#!/usr/bin/env bash
set -euo pipefail

url="${ART_URL:-http://localhost:8081/artifactory}/myapp-local/developer-test"
auth="developer:${DEV_PASSWORD:?Задайте DEV_PASSWORD}"
admin="admin:${ART_PASSWORD:?Задайте ART_PASSWORD}"
request() {
    curl -sS -o /dev/null -w '%{http_code}' -u "$auth" "$@" "$url/test.txt"
}
put=$(echo test | request -T -)
echo "developer PUT: HTTP $put"
[[ $put == 201 ]]
delete=$(request -X DELETE)
echo "developer DELETE: HTTP $delete"
curl -fsS -u "$admin" -X DELETE "$url/test.txt" -o /dev/null -w 'admin DELETE: HTTP %{http_code}\n'
if curl -fsS -u "$admin" "${ART_URL:-http://localhost:8081/artifactory}/api/storage/myapp-local/developer-test/" | jq -e '.children == []' >/dev/null; then
    curl -fsS -u "$admin" -X DELETE "$url/" -o /dev/null
fi
[[ $delete == 403 ]]
