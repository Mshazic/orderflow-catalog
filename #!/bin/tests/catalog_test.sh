#!/bin/sh
set -eu

output="$(sh ./catalog.sh --once)"

case "$output" in
  *'"service":"catalog"'*) ;;
  *)
    printf '%s\n' 'expected the Catalog service name' >&2
    exit 1
    ;;
esac

case "$output" in
  *'"status":"ok"'*) ;;
  *)
    printf '%s\n' 'expected an ok status' >&2
    exit 1
    ;;
esac

printf '%s\n' 'catalog tests passed'
