#!/usr/bin/env bash
set -euo pipefail

url="${ART_URL:-http://localhost:8081/artifactory}/myapp-all/junit/junit/4.13.2/junit-4.13.2.jar"
jar=$(mktemp)
trap 'rm -f "$jar"' EXIT
curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -o "$jar" -w 'HTTP %{http_code}\n' "$url"
sum=$(shasum -a 256 "$jar" | cut -d' ' -f1)
echo "SHA-256: $sum"
[[ $sum == "$(jq -r .checksums.sha256 "$(dirname "$0")/../pro06-remote/cached.json")" ]]
