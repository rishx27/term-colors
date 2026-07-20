# shellcheck shell=bash
# Optional prompt colors. Source it from ~/.bashrc:
#   . /path/to/term-colors/bashrc/colors.bashrc

if [ -n "${BASH_VERSION:-}" ]; then
  _colors_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")"/.. && pwd)
  # shellcheck source=../palette/colors.sh
  . "$_colors_dir/palette/colors.sh"
  unset _colors_dir

  PS1_USER="${C_BOLD}${C_GREEN}"
  PS1_PATH="${C_BOLD}${C_BLUE}"
  PS1_GIT="${C_MAGENTA}"
  PS1_RESET="${C_RESET}"

  # Short git branch name for the prompt, empty outside a repository.
  prompt_git_branch() {
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null) || return 0
    printf '%s' "$branch"
  }
fi
