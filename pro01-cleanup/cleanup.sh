#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
keep=2
versions=$(./versions.sh)
total=$(printf '%s\n' "$versions" | awk 'NF {n++} END {print n+0}')
echo "Найдено версий: $total, оставляю $keep"
if (( total <= keep )); then exit 0; fi

while read -r version; do
    curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -X DELETE \
        -o /dev/null "$url/myapp-local/myapp/$version/"
    echo "Удалил $version"
done < <(head -n "$((total - keep))" <<< "$versions")
