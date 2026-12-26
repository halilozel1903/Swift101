#!/usr/bin/env bash
# Runs every lesson and compares what it prints with the lines after "//>".
# Usage: scripts/check-lessons.sh [part of a lesson name]
set -uo pipefail
cd "$(dirname "$0")/.."

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
count=0
failed=()
for file in Lessons/*"${1:-}"*.playground/Contents.swift; do
  name="$(basename "$(dirname "$file")" .playground)"
  sed -n 's|^//> \{0,1\}||p' "$file" > "$work/expected"
  cp "$file" "$work/main.swift"
  if swiftc -swift-version 6 -warnings-as-errors "$work/main.swift" -o "$work/lesson" 2> "$work/errors" \
    && "$work/lesson" > "$work/actual" && diff -u "$work/expected" "$work/actual"; then
    echo "ok      $name"
  else
    echo "FAILED  $name"
    cat "$work/errors"
    failed+=("$name")
  fi
  count=$((count + 1))
done

echo "$count lessons, ${#failed[@]} failed"
[ "$count" -gt 0 ] && [ "${#failed[@]}" -eq 0 ]
