#!/usr/bin/env bash
# Runs every playground's Contents.swift with the Swift command-line tool.
# Usage: scripts/run-playgrounds.sh
set -euo pipefail

cd "$(dirname "$0")/.."

failed=()
count=0
while IFS= read -r -d '' file; do
  count=$((count + 1))
  echo "::group::${file}"
  if ! swift "$file"; then
    failed+=("$file")
  fi
  echo "::endgroup::"
done < <(find . -path '*.playground/Contents.swift' -print0 | sort -z)

echo "Ran ${count} playgrounds."
if [ ${#failed[@]} -gt 0 ]; then
  printf 'Failed: %s\n' "${failed[@]}"
  exit 1
fi
