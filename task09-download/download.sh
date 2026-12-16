#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
file=myapp-1.0.0.tar.gz
curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -O "$url/myapp-local/myapp/1.0.0/$file"
ls -la "$file"
tar -tzf "$file"
