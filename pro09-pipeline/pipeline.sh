#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

version=${1:?Использование: ./pipeline.sh <версия>}
echo "1. Публикация $version"
# publish.sh умеет собрать любой номер. В CI разрешаю только подготовленный релиз.
prepared=$(cat ../pro02-publish/myapp/VERSION)
if [[ $version != "$prepared" ]]; then
    echo "Ошибка публикации: версия $version не подготовлена (есть $prepared)" >&2
    exit 1
fi
../pro02-publish/publish.sh "$version"

echo "2. Деплой"
../pro03-deploy/deploy.sh

echo "3. Проверка"
actual=$(cat ../pro03-deploy/deploy/VERSION)
if [[ $actual != "$version" ]]; then
    echo "Ожидал $version, развёрнута $actual" >&2
    exit 1
fi
echo "В продуктиве версия $actual"
