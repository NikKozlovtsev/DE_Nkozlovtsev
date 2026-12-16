#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

url=${ART_URL:-http://localhost:8081/artifactory}
auth="admin:${ART_PASSWORD:?Задайте ART_PASSWORD}"
version=$(cat myapp/VERSION)
path="myapp/$version/myapp-$version.tar.gz"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

COPYFILE_DISABLE=1 tar -czf "$tmp/dev.tar.gz" -C myapp .
dev=$(curl -fsS -u "$auth" -T "$tmp/dev.tar.gz" "$url/myapp-dev-local/$path" | jq -er .checksums.sha256)
curl -fsS -u "$auth" -o "$tmp/promo.tar.gz" "$url/myapp-dev-local/$path"
sum=$(shasum -a 256 "$tmp/promo.tar.gz" | cut -d' ' -f1)
[[ $sum == "$dev" ]]
[[ $(tar -xOzf "$tmp/promo.tar.gz" ./VERSION) == "$version" ]]

prod=$(curl -fsS -u "$auth" -H "X-Checksum-Sha256: $sum" \
    -T "$tmp/promo.tar.gz" "$url/myapp-prod-local/$path" | jq -er .checksums.sha256)
echo "Версия $version"
echo "dev:   $dev"
echo "файл:  $sum"
echo "prod:  $prod"
[[ $dev == "$prod" ]]
