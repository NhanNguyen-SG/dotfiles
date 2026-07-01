# Interactive shell defaults
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_REDUCE_BLANKS
setopt AUTO_CD
setopt INTERACTIVE_COMMENTS

autoload -Uz compinit
compinit

if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

alias ll='ls -lah'
alias gs='git status -sb'
alias gd='git diff'
alias ..='cd ..'

export EDITOR="${EDITOR:-code --wait}"
export VISUAL="$EDITOR"
