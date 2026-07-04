#!/usr/bin/env bash
# Terminal color definitions shared by the swatch tool and the shell prompt.
# Source it: . palette/colors.sh

if [ "${COLORS_SH_LOADED:-0}" = "1" ]; then
  return 0 2>/dev/null || exit 0
fi
COLORS_SH_LOADED=1

# Text attributes.
C_RESET=$'\033[0m'
C_BOLD=$'\033[1m'
C_DIM=$'\033[2m'
C_UNDERLINE=$'\033[4m'

# Basic foreground colors.
C_BLACK=$'\033[30m'
C_RED=$'\033[31m'
C_GREEN=$'\033[32m'
C_YELLOW=$'\033[33m'
C_BLUE=$'\033[34m'
C_MAGENTA=$'\033[35m'
C_CYAN=$'\033[36m'
C_WHITE=$'\033[37m'

# Bright foreground colors.
C_BRIGHT_BLACK=$'\033[90m'
C_BRIGHT_RED=$'\033[91m'
C_BRIGHT_GREEN=$'\033[92m'
C_BRIGHT_YELLOW=$'\033[93m'
C_BRIGHT_BLUE=$'\033[94m'
C_BRIGHT_MAGENTA=$'\033[95m'
C_BRIGHT_CYAN=$'\033[96m'
C_BRIGHT_WHITE=$'\033[97m'

# Background colors used for the swatch blocks.
C_BG_BLACK=$'\033[40m'
C_BG_RED=$'\033[41m'
C_BG_GREEN=$'\033[42m'
C_BG_YELLOW=$'\033[43m'
C_BG_BLUE=$'\033[44m'
C_BG_MAGENTA=$'\033[45m'
C_BG_CYAN=$'\033[46m'
C_BG_WHITE=$'\033[47m'

# Stable order used by the renderer and by the tests.
COLOR_NAMES=(
  black red green yellow blue magenta cyan white
  bright_black bright_red bright_green bright_yellow
  bright_blue bright_magenta bright_cyan bright_white
)

# Resolve a color name to its escape sequence. Returns 1 when unknown.
color_code() {
  local name=${1,,}
  case $name in
    reset) printf '%s' "$C_RESET" ;;
    bold) printf '%s' "$C_BOLD" ;;
    dim) printf '%s' "$C_DIM" ;;
    underline) printf '%s' "$C_UNDERLINE" ;;
    black) printf '%s' "$C_BLACK" ;;
    red) printf '%s' "$C_RED" ;;
    green) printf '%s' "$C_GREEN" ;;
    yellow) printf '%s' "$C_YELLOW" ;;
    blue) printf '%s' "$C_BLUE" ;;
    magenta) printf '%s' "$C_MAGENTA" ;;
    cyan) printf '%s' "$C_CYAN" ;;
    white) printf '%s' "$C_WHITE" ;;
    bright_black) printf '%s' "$C_BRIGHT_BLACK" ;;
    bright_red) printf '%s' "$C_BRIGHT_RED" ;;
    bright_green) printf '%s' "$C_BRIGHT_GREEN" ;;
    bright_yellow) printf '%s' "$C_BRIGHT_YELLOW" ;;
    bright_blue) printf '%s' "$C_BRIGHT_BLUE" ;;
    bright_magenta) printf '%s' "$C_BRIGHT_MAGENTA" ;;
    bright_cyan) printf '%s' "$C_BRIGHT_CYAN" ;;
    bright_white) printf '%s' "$C_BRIGHT_WHITE" ;;
    *) return 1 ;;
  esac
}

# Nginx access log status class: 2xx green, 3xx cyan, 4xx yellow, 5xx red.
log_status_color() {
  local status=${1:-0}
  case $status in
    2??) printf '%s' "$C_GREEN" ;;
    3??) printf '%s' "$C_CYAN" ;;
    4??) printf '%s' "$C_YELLOW" ;;
    5??) printf '%s' "$C_RED" ;;
    *) printf '%s' "$C_DIM" ;;
  esac
}

# Wrap text in a named color and reset afterwards.
paint() {
  local name=$1
  shift
  local code
  code=$(color_code "$name") || return 2
  printf '%s%s%s' "$code" "$*" "$C_RESET"
}
