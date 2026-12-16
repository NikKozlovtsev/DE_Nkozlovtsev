#!/usr/bin/env bash
set -euo pipefail

curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" \
    "${ART_URL:-http://localhost:8081/artifactory}/api/repositories" | jq .
