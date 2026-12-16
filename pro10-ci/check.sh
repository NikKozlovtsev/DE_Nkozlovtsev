#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

for script in task*/*.sh pro*/*.sh; do
    bash -n "$script"
    test -x "$script"
done
for report in task*/*.json pro*/*.json; do
    jq empty "$report"
done
echo "Синтаксис Bash и JSON проверен"

for app in task06-build-app task11-new-version pro02-publish pro08-promotion; do
    test -s "$app/myapp/VERSION"
    [[ $(python3 "$app/myapp/main.py") == "hello from myapp"* ]]
done
echo "Приложения запускаются"

sha=$(cat task13-pipe/sha256.txt)
[[ $sha =~ ^[a-f0-9]{64}$ ]]
for file in task07-upload/response.json task12-file-info/file.json; do
    [[ $(jq -er .checksums.sha256 "$file") == "$sha" ]]
done
jq -e '.results | length == 1 and .[0].path == "myapp/1.0.0"' task15-aql/version.json >/dev/null
grep -q 'Неверная сумма: HTTP 409' task14-checksum/result.txt
grep -q 'developer DELETE: HTTP 403' pro04-permissions/result.txt
grep -q "$(jq -er .checksums.sha256 pro06-remote/cached.json)" pro07-virtual/result.txt
awk 'NR == 2 {sum=$2} NR >= 3 && $2 != sum {exit 1} END {if (NR != 4) exit 1}' pro08-promotion/checksums.txt
grep -Fxq "В продуктиве версия $(cat pro02-publish/myapp/VERSION)" pro09-pipeline/success.txt
grep -Fxq 'Код выхода: 1' pro09-pipeline/failure.txt
echo "Результаты публикации, поиска, проверки прав и деплоя согласованы"
