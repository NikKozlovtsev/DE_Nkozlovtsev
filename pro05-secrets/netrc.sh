#!/usr/bin/env bash
set -euo pipefail

# Изолирую учебный .netrc от пользовательских настроек curl.
export HOME
HOME=$(mktemp -d)
trap 'rm -f "$HOME/.netrc"; rmdir "$HOME"' EXIT
umask 077
printf 'machine localhost\nlogin admin\npassword %s\n' "${ART_PASSWORD:?Задайте ART_PASSWORD}" > "$HOME/.netrc"
chmod 600 "$HOME/.netrc"
curl -fsS -n http://localhost:8081/artifactory/api/repositories | jq .
