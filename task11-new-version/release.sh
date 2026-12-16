#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
version=$(cat myapp/VERSION)
file="myapp-$version.tar.gz"
COPYFILE_DISABLE=1 tar -czf "$file" -C myapp .
curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -T "$file" \
    "$url/myapp-local/myapp/$version/$file" | jq .
