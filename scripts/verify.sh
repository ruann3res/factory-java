#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ ! -f ./mvnw ]]; then
  echo 'Maven Wrapper missing: generate or restore it before verification.' >&2
  exit 1
fi
bash ./mvnw -B -ntp verify
