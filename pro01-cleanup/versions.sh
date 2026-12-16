#!/usr/bin/env bash
set -euo pipefail

url=${ART_URL:-http://localhost:8081/artifactory}
curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" "$url/api/storage/myapp-local/myapp/" |
    jq -r '[.children[] | select(.folder) | .uri | ltrimstr("/")
            | select(test("^[0-9]+[.][0-9]+[.][0-9]+$"))]
           | sort_by(split(".") | map(tonumber))[]'
