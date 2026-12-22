#!/usr/bin/env bash

set -euo pipefail

for input in diagrams/*.mmd; do
  [ -f "$input" ] || continue
  output="${input%.mmd}.svg"

  npx --yes @mermaid-js/mermaid-cli@11.4.2 \
    -i "$input" \
    -o "$output" \
    -b white
done
