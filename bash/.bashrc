# Omarchy's environment is also needed by non-interactive shells.
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

[[ $- != *i* ]] && return

# Load Omarchy's aliases, functions, and shell integrations.
source "$OMARCHY_PATH/default/bash/rc"

# Keep Omarchy's agent-account wrappers ahead of user binaries.
[[ ":$PATH:" == *":$HOME/.opencode/bin:"* ]] || export PATH="$PATH:$HOME/.opencode/bin"

alias hx='helix'
alias ya='yazi'

# Change to Yazi's last directory when it exits.
yazi() {
  local tmp cwd status
  tmp="$(mktemp -t yazi-cwd.XXXXXX)" || return
  command yazi "$@" --cwd-file="$tmp"
  status=$?
  cwd="$(<"$tmp")"
  if [[ -n "$cwd" && "$cwd" != "$PWD" ]]; then
    cd -- "$cwd" || status=$?
  fi
  rm -f -- "$tmp"
  return "$status"
}

if command -v helix &>/dev/null; then
  export EDITOR="helix"
  export VISUAL="helix"
  export SUDO_EDITOR="helix"
  alias vi='helix'
  alias vim='helix'
fi

HISTCONTROL=ignoreboth
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend checkwinsize
set -o vi
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

if command -v eza &>/dev/null; then
  unalias ls lt 2>/dev/null || true
  function ls { eza --icons --header --sort=Name -l "$@"; }
  function la { eza --icons --header --sort=Name -la "$@"; }
  function lt { eza --tree --icons --sort=type "$@"; }
fi

if command -v fzf &>/dev/null; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git 2> /dev/null || find . -type f'
  export FZF_DEFAULT_OPTS='--height 50% --layout=default --border --color=dark'
  export FZF_CTRL_T_OPTS='--height=70% --layout=reverse --border=rounded --info=inline --border-label=" Files " --prompt="Files > " --header="Type to filter | Tab: select | Enter: insert | Esc: cancel"'
  export FZF_CTRL_R_OPTS='--height=70% --layout=reverse --border=rounded --info=inline --border-label=" History " --prompt="History > " --header="Type to search | Enter: insert | Esc: cancel"'
fi

if [[ -f "$HOME/.cargo/env" ]]; then
  source "$HOME/.cargo/env"
fi

