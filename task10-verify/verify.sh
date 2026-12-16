#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
file=myapp-1.0.0.tar.gz
server=$(curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" \
    "$url/api/storage/myapp-local/myapp/1.0.0/$file" | jq -er .checksums.sha256)
sha() { shasum -a 256 "$1" | cut -d' ' -f1; }

local_sum=$(sha "../task09-download/$file")
echo "Скачанный файл: $local_sum"
echo "Сервер:         $server"
[[ $local_sum == "$server" ]]

# Порчу только временную копию.
copy=$(mktemp)
trap 'rm -f "$copy"' EXIT
cp "../task09-download/$file" "$copy"
echo 'кусок мусора' >> "$copy"
changed=$(sha "$copy")
echo "После подмены:  $changed"
[[ $changed != "$server" ]]
