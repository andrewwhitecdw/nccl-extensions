#!/usr/bin/env bash
set -euo pipefail

sanitize() {
  echo "$1" | tr -d '[:space:].'
}

check() {
  local input=$1 expected=$2 actual
  actual=$(sanitize "$input")
  if [ "$actual" != "$expected" ]; then
    echo "FAIL: sanitize('$input') = '$actual', expected '$expected'" >&2
    exit 1
  fi
}

check "9.0" "90"
check "8.6" "86"
check "12.0" "120"
check " 9.0 " "90"
