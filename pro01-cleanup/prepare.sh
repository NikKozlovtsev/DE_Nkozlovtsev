#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/myapp"
for version in 1.0.{2..4}; do
    echo "$version" > "$tmp/myapp/VERSION"
    echo "print('hello from myapp v$version')" > "$tmp/myapp/main.py"
    file="myapp-$version.tar.gz"
    COPYFILE_DISABLE=1 tar -czf "$tmp/$file" -C "$tmp/myapp" .
    curl -fsS -u "admin:${ART_PASSWORD:?Задайте ART_PASSWORD}" -T "$tmp/$file" \
        "$url/myapp-local/myapp/$version/$file" | jq -r .path
done
