#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

version=$(cat myapp/VERSION)
archive="myapp-$version.tar.gz"
COPYFILE_DISABLE=1 tar -czf "$archive" -C myapp .
tar -tzf "$archive"
