#!/usr/bin/env bash
# Validate the palette definitions, the helpers, and palette.json.
set -u

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")"/.. && pwd)
# shellcheck source=../palette/colors.sh
. "$ROOT/palette/colors.sh"

failures=0

check() {
  local label=$1
  shift
  if "$@"; then
    printf 'ok   %s\n' "$label"
  else
    printf 'FAIL %s\n' "$label"
    failures=$((failures + 1))
  fi
}

assert_named_colors() {
  local name code
  for name in "${COLOR_NAMES[@]}"; do
    code=$(color_code "$name") || { printf 'missing %s\n' "$name"; return 1; }
    if [ -z "$code" ]; then
      printf 'empty %s\n' "$name"
      return 1
    fi
  done
  return 0
}

assert_unknown_rejected() {
  if color_code "notacolor" >/dev/null 2>&1; then
    return 1
  fi
  return 0
}

assert_status_mapping() {
  [ "$(log_status_color 200)" = "$C_GREEN" ] || return 1
  [ "$(log_status_color 301)" = "$C_CYAN" ] || return 1
  [ "$(log_status_color 404)" = "$C_YELLOW" ] || return 1
  [ "$(log_status_color 503)" = "$C_RED" ] || return 1
  [ "$(log_status_color "n/a")" = "$C_DIM" ] || return 1
  return 0
}

assert_palette_json() {
  python3 - "$ROOT/palette/palette.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    data = json.load(handle)
assert "default" in data, "default theme missing"
assert "nginx" in data, "nginx theme missing"
for theme, entry in data.items():
    colors = entry["colors"]
    assert colors, theme
    for name, spec in colors.items():
        assert "ansi" in spec, name
        assert "hex" in spec, name
PY
}

check "named colors resolve" assert_named_colors
check "unknown color rejected" assert_unknown_rejected
check "status mapping" assert_status_mapping
check "palette.json parses" assert_palette_json

if [ "$failures" -gt 0 ]; then
  printf '%d check(s) failed\n' "$failures" >&2
  exit 1
fi

printf 'all palette checks passed\n'
