#!/usr/bin/env bash
set -euo pipefail

url="${ART_URL:-http://localhost:8081/artifactory}/maven-central/junit/junit/4.13.2/junit-4.13.2.jar"
for i in 1 2; do
    curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -o /dev/null \
        -w "Запрос $i: HTTP %{http_code}, %{size_download} байт, %{time_total} с\n" "$url"
done
