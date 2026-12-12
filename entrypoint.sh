#!/usr/bin/env bash
set -e

CODE_PATH="${1:-}"

git config --global --add safe.directory '*'

. "${IDF_PATH}/export.sh"

echo "ESP-IDF version: $(idf.py --version)"

if [ -n "${CODE_PATH}" ]; then
  cd "${CODE_PATH}"
fi

idf.py build
