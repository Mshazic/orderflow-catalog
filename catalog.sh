#!/bin/sh
set -eu

print_catalog() {
    printf '%s\n' '{"service":"catalog","status":"ok","items":[{"sku":"NW-101","name":"Keyboard"},{"sku":"NW-102","name":"Wireless Mouse"}]}'
}

print_catalog

if [ "${1:-}" = "--once" ]; then
  exit 0
fi

trap 'exit 0' TERM INT
while :; do
  sleep 3600 &
  wait "$!"
done
