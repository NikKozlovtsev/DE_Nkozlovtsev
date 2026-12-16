#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
auth="admin:${ART_PASSWORD:?Задайте ART_PASSWORD}"
file=myapp-1.0.1.tar.gz
path="myapp-local/myapp/1.0.1-checked/$file"
cp "../task11-new-version/$file" .
sum=$(shasum -a 256 "$file" | cut -d' ' -f1)

upload() {
    curl -sS -u "$auth" -H "X-Checksum-Sha256: $1" -T "$file" \
        -o /dev/null -w '%{http_code}' "$url/$path"
}

good=$(upload "$sum")
echo "Верная сумма: HTTP $good"
[[ $good == 201 ]]
bad=$(upload 0000)
echo "Неверная сумма: HTTP $bad"
[[ $bad == 409 ]]
server=$(curl -fsS -u "$auth" "$url/api/storage/$path" | jq -er .checksums.sha256)
echo "SHA-256 на сервере после отказа: $server"
[[ $server == "$sum" ]]
