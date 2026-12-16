#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url="${ART_URL:-http://localhost:8081/artifactory}/api/storage/myapp-local/myapp"
auth="admin:${ART_PASSWORD:?Задайте ART_PASSWORD}"
curl -fsS -u "$auth" "$url/1.0.0/myapp-1.0.0.tar.gz" | jq . > file.json
curl -fsS -u "$auth" "$url/" | jq . > folder.json
cat file.json folder.json
