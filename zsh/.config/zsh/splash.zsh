# ~/.config/zsh/splash.zsh
# WezTerm welcome screen: glyph banner + 10 keybinding drills.
#
#   splash            show it again
#   NO_SPLASH=1       (export in .zshrc) stop it showing on new shells
#
# Swap drills in/out as they become muscle memory. Format: 'keys::what it does'

typeset -ga SPLASH_LEFT=(
  '⌃A v · ⌃A s::split right · below'
  '⌘⌥ h j k l::move between panes'
  '⌃A z::zoom pane'
  '⌥← · ⌥→::jump a word'
  '⌃R::search shell history'
)
typeset -ga SPLASH_RIGHT=(
  '💪 s f::find files'
  '💪 s g::grep the project'
  '💪 w v · 💪 w s::split right · below'
  '⌃h j k l::move between windows'
  '💪 .::recent files'
)

# Truecolor foreground from a hex string (Catppuccin Mocha palette below)
_splash_rgb() { printf '\e[38;2;%d;%d;%dm' $((16#${1[1,2]})) $((16#${1[3,4]})) $((16#${1[5,6]})); }

# Pad a plain string to a display width (handles multi-byte glyphs)
_splash_pad() {
  local s=$1 w=$2 n
  n=$(( w - ${(m)#s} ))
  (( n < 0 )) && n=0
  printf '%s%*s' "$s" $n ''
}

splash() {
  emulate -L zsh
  local reset=$'\e[0m' bold=$'\e[1m'
  local text=$(_splash_rgb cdd6f4) sub=$(_splash_rgb a6adc8) dim=$(_splash_rgb 6c7086)
  local key=$(_splash_rgb fab387) head=$(_splash_rgb 89b4fa) hot=$(_splash_rgb f38ba8)
  local -a grad=(f5c2e7 cba6f7 b4befe 89b4fa 74c7ec 94e2d5)

  local -a art=(
    '███╗   ███╗ ██╗'
    '████╗ ████║███║'
    '██╔████╔██║╚██║'
    '██║╚██╔╝██║ ██║'
    '██║ ╚═╝ ██║ ██║'
    '╚═╝     ╚═╝ ╚═╝'
  )
  local chip=$(sysctl -n machdep.cpu.brand_string 2>/dev/null)
  local mem=$(( $(sysctl -n hw.memsize 2>/dev/null) / 1073741824 ))
  local -a info=(
    ''
    "${text}${bold}t h i r d   a r m"
    "${sub} macOS $(sw_vers -productVersion)  ·  ${chip#Apple }  ·  ${mem} GB"
    "${sub} wezterm  ·   zsh  ·   neovim"
    "${dim}$(date '+%A %d %B  ·  %H:%M')"
    ''
  )

  local cols=${COLUMNS:-120}
  local W=$(( cols - 4 < 100 ? cols - 4 : 100 ))
  local margin left_pad art_pad
  printf -v margin '%*s' $(( (cols - W) / 2 )) ''
  printf -v art_pad '%*s' $(( (cols - 66) / 2 > 0 ? (cols - 66) / 2 : 0 )) ''

  # Banner
  print
  local i
  for i in {1..6}; do
    print -r -- "${art_pad}$(_splash_rgb $grad[i])${art[i]}${reset}     ${info[i]}${reset}"
  done
  print

  # Drill columns
  local colw=$(( W / 2 )) kw=18
  local focus=$(( RANDOM % 10 + 1 ))
  local divider=${(l:$((colw - 2))::─:)}

  _splash_cell() {
    local entry=$1 n=$2 k=${1%%::*} d=${1#*::} mark
    if (( n == focus )); then mark="${hot}▶ "; else mark="${dim}· "; fi
    printf '%s%s%s%s' "$mark" "$key$bold" "$(_splash_pad "$k" $kw)$reset" "$text$(_splash_pad "$d" $(( colw - 2 - kw )))"
  }

  print -r -- "${margin}  ${head}${bold}$(_splash_pad '  WEZTERM · SHELL' $colw)$(_splash_pad '  NEOVIM   (💪 = leader)' $colw)${reset}"
  print -r -- "${margin}${dim}  ${divider}  ${divider}${reset}"
  for i in {1..5}; do
    print -r -- "${margin}  $(_splash_cell "$SPLASH_LEFT[i]" $i)$(_splash_cell "$SPLASH_RIGHT[i]" $(( i + 5 )))${reset}"
  done
  print
  print -r -- "${margin}  ${hot}▶${dim} today's focus — use it every chance you get    ·    splash to show again${reset}"
  print

  unfunction _splash_cell
}
