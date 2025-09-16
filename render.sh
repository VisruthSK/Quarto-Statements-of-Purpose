#!/usr/bin/env bash
set -euo pipefail

# Render Personal Statement or any arbitrary files here. SOP handled in loop.
quarto render PS.qmd &

shopt -s nullglob
profiles=( _quarto-*.yml _quarto-*.yaml )
if ((${#profiles[@]}==0)); then
  wait
  echo "No Quarto profiles found." >&2
  exit 1
fi

is_submitted() {
  local f=$1
  if command -v yq >/dev/null 2>&1; then
    yq -e '.submitted == true' "$f" >/dev/null 2>&1
  else
    grep -Eq '^[[:space:]]*submitted:[[:space:]]*true([[:space:]]*($|#))' "$f"
  fi
}

# Render the SOP, customized by each college profile.
for pf in "${profiles[@]}"; do
  if is_submitted "$pf"; then
    echo "skip $pf (submitted: true)"
    continue
  fi
  quarto render SOP.qmd --profile "$(pf=${pf#_quarto-}; printf %s "${pf%.*}")"
done

wait
