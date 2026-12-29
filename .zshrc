# zsh configuration

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

[[ -n "$HOMEBREW_PREFIX" ]] && fpath+=("$HOMEBREW_PREFIX/share/zsh/site-functions")

autoload -Uz promptinit;
promptinit;
[[ -f "$HOMEBREW_PREFIX/share/zsh/site-functions/prompt_pure_setup" ]] && prompt pure

publish () {
  git fetch
  if [[ $(git rev-parse HEAD) != $(git rev-parse @{u}) ]]; then
    return 1
  fi
  npm version $1 && git push origin --tags
}

alias pg_start="launchctl load ''"
alias pg_stop="launchctl unload ''"

alias g="git"
alias ga="git add ."
alias gp="git push"
alias gc="git commit"
alias gpu="git push origin -u"
# alias nr="npm run"
# alias fpush="git push --force origin $(git rev-parse --abbrev-ref HEAD);"
alias gs="git status"
alias gco="git checkout"
command -v code >/dev/null && alias c="code"
alias gcob="git checkout -b"
command -v bat >/dev/null && alias cat="bat"
command -v prettyping >/dev/null && alias ping="prettyping --nolegend"
alias kn="killall node -9"
alias ..="cd ../"
alias ....="cd ../../"

# export PATH=/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH
# export PATH=~/.npm-global/bin:$PATH


[ -f "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# if we have autojump installed, let's use it
  [ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh
# source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

autoload -Uz compinit
compinit

# Bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
