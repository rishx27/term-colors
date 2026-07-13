#!/usr/bin/env bash
# Render palette swatches and sample nginx access log lines.
set -u

ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")"/.. && pwd)
# shellcheck source=../palette/colors.sh
. "$ROOT/palette/colors.sh"

names_only=0
sample_log=0
theme="default"

usage() {
  cat <<'USAGE'
usage: swatch.sh [--names-only] [--sample-log] [--theme NAME]

  --names-only  print color names without escape codes
  --sample-log  render sample nginx access log lines by status
  --theme NAME  palette key from palette/palette.json (default: default)
  --help        show this message and exit
USAGE
}

while [ "$#" -gt 0 ]; do
  case $1 in
    --names-only) names_only=1 ;;
    --sample-log) sample_log=1 ;;
    --theme)
      if [ "$#" -lt 2 ]; then
        printf 'swatch: --theme needs a value\n' >&2
        exit 2
      fi
      theme=$2
      shift
      ;;
    --help|-h) usage; exit 0 ;;
    *)
      printf 'swatch: unknown flag %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
  shift
done

theme_exists() {
  python3 - "$ROOT/palette/palette.json" "$1" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    data = json.load(handle)
sys.exit(0 if sys.argv[2] in data else 1)
PY
}

if ! theme_exists "$theme"; then
  printf 'swatch: unknown theme %s\n' "$theme" >&2
  exit 3
fi

render_names() {
  printf '%s\n' "${COLOR_NAMES[*]}"
}

render_swatches() {
  local name
  for name in "${COLOR_NAMES[@]}"; do
    printf '%-16s %s\n' "$name" "$(paint "$name" '#### sample text ####')"
  done
}

render_log() {
  local line status
  while IFS= read -r line; do
    status=${line%% *}
    printf '%s%s%s\n' "$(log_status_color "$status")" "$line" "$C_RESET"
  done <<'LOG'
200 GET /index.html
301 GET /old-page
404 GET /missing.png
500 POST /api/checkout
502 GET /api/status
LOG
}

if [ "$names_only" -eq 1 ]; then
  render_names
elif [ "$sample_log" -eq 1 ]; then
  render_log
else
  render_swatches
  printf '\n'
  render_log
fi

exit 0
