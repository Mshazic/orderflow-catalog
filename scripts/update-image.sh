#!/usr/bin/env bash
set -euo pipefail

image_uri="${1:?usage: update-image.sh IMAGE_URI EXPECTED_TAG MANIFEST}"
expected_tag="${2:?usage: update-image.sh IMAGE_URI EXPECTED_TAG MANIFEST}"
manifest="${3:?usage: update-image.sh IMAGE_URI EXPECTED_TAG MANIFEST}"
actual_tag="${image_uri##*:}"

if [[ "$actual_tag" != "$expected_tag" ]]; then
  printf 'refusing image tag %s; expected commit tag %s\n' \
    "$actual_tag" "$expected_tag" >&2
  exit 1
fi

updated=''
image_lines=0
while IFS= read -r line || [[ -n "$line" ]]; do
  if [[ "$line" =~ ^([[:space:]]*)image:[[:space:]] ]]; then
    line="${BASH_REMATCH[1]}image: ${image_uri}"
    image_lines=$((image_lines + 1))
  fi
  updated+="${line}"$'\n'
done < "$manifest"

if [[ "$image_lines" -ne 1 ]]; then
  printf 'expected exactly one image field in %s, found %s\n' \
    "$manifest" "$image_lines" >&2
  exit 1
fi

printf '%s' "$updated" > "$manifest"
printf 'updated %s to %s\n' "$manifest" "$image_uri"