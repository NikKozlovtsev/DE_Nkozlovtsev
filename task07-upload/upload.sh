#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
file=myapp-1.0.0.tar.gz
cp "../task06-build-app/$file" .
curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" \
    -T "$file" "$url/myapp-local/myapp/1.0.0/$file" | jq .
