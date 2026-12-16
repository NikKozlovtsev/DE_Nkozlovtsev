#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
auth="admin:${ART_PASSWORD:?Задайте ART_PASSWORD}"
latest=$(../pro01-cleanup/versions.sh | tail -n 1)
if [[ -z $latest ]]; then
    echo "Нет доступных версий myapp" >&2
    exit 1
fi
echo "Последняя версия: $latest"

path="myapp-local/myapp/$latest/myapp-$latest.tar.gz"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsS -u "$auth" -o "$tmp/app.tar.gz" "$url/$path"
sum=$(curl -fsS -u "$auth" "$url/api/storage/$path" | jq -er .checksums.sha256)
printf '%s  %s\n' "$sum" "$tmp/app.tar.gz" | shasum -a 256 -c -s
mkdir "$tmp/app"
tar -xzf "$tmp/app.tar.gz" -C "$tmp/app"
if [[ $(cat "$tmp/app/VERSION") != "$latest" ]]; then
    echo "Версия в архиве не совпадает с выбранной" >&2
    exit 1
fi
mkdir -p deploy
cp "$tmp/app/main.py" "$tmp/app/VERSION" deploy/
echo "Развёрнута версия: $(cat deploy/VERSION)"
