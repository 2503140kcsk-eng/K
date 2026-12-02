#!/usr/bin/env bash
set -euo pipefail

if grep -R -n -E '(^|[^[:alnum:]_])(sorry|admit)([^[:alnum:]_]|$)' \
  OmegaRH.lean OmegaRH --include='*.lean'; then
  echo "Forbidden unfinished proof token found in OmegaRH Lean sources." >&2
  exit 1
fi

echo "No sorry/admit tokens found in Ω-RH Lean sources."
