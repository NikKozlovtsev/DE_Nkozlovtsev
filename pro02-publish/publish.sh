#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

version=${1:?Использование: ./publish.sh <версия>}
url=${ART_URL:-http://localhost:8081/artifactory}
PASSWORD="${ART_PASSWORD:?Задайте переменную ART_PASSWORD}"
auth="${ART_USER:-admin}:$PASSWORD"
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Неверный формат версии: $version" >&2
    exit 1
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -R myapp "$tmp/"
echo "$version" > "$tmp/myapp/VERSION"
file="myapp-$version.tar.gz"
target="$url/myapp-local/myapp/$version/$file"
COPYFILE_DISABLE=1 tar -czf "$file" -C "$tmp/myapp" .
sum=$(shasum -a 256 "$file" | cut -d' ' -f1)
code=$(curl -sS -u "$auth" -o /dev/null -w '%{http_code}' \
    -H "X-Checksum-Sha256: $sum" -T "$file" "$target")
if [[ $code != 201 ]]; then
    echo "Ошибка публикации: HTTP $code" >&2
    exit 1
fi
curl -fsS -u "$auth" -o "$tmp/download" "$target"
cmp "$file" "$tmp/download"
echo "Опубликовано: $file (HTTP $code)"
echo "Скачанный архив совпал с исходным, SHA-256: $sum"
