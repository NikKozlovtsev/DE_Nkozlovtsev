#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
search() {
    curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -H "Content-Type: text/plain" \
        --data-binary "$1" "$url/api/search/aql" | jq .
}
search @all.aql > all.json
search @version.aql > version.json
jq -e '.results | length == 1 and .[0].name == "myapp-1.0.0.tar.gz"' version.json > /dev/null
cat version.json
