
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !! __conda_setup="$('$HOME/opt/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/opt/miniconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/opt/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/opt/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export VISUAL=nvim
export EDITOR=nvim

export PATH="${HOME}/.local/bin:/opt/homebrew/Cellar/bash/5.2.37/bin:/opt/homebrew/bin:$PATH"
alias python="python3"
alias ll="ls -alhHG --color=always"
alias la="ls -ahHG --color=always"
alias l="ls -a"

# git aliases
alias glo="git log --oneline --graph"
alias gloa="git log --oneline --graph --all"
alias gs="git status"
alias gcm="git commit -am"
alias gs="git status"
alias gd="git diff"
alias gdss="git diff --stat"
alias gds="git diff --shortstat"

# gh cli aliases
alias ghs="gh stack"

setopt PROMPT_SUBST

export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && . "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && . "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

newline=$'\n'
upper=$'\u2554'
lower=$'\u255a'
arrow=$'\u276f'
yellow=$'\u1b[33m'
no_color=$'\u1b[0m'
l_paren=$'\u0028'
r_paren=$'\u0029'

. "$HOME/.config/git-prompt.sh/git-prompt.sh"

export VIRTUAL_ENV_DISABLE_PROMPT=1

_venv_prompt() {
  if [[ -n "$VIRTUAL_ENV" ]]; then
    echo "("$(basename "$VIRTUAL_ENV")")%{$newline%}"
  fi
}

PROMPT='$(_venv_prompt)'"${upper}"'[%F{green}%n%f@%F{red}%m%f] %{$arrow%} %F{blue}%~%f %{$(__git_ps1 "${l_paren}${yellow}%s${no_color}${r_paren}")%}'"${newline}${lower} \$ "


export EDITOR="$(which nvim)"

bindkey -v
bindkey "^?" backward-delete-char
bindkey "^H" backward-delete-char
bindkey "^[^?" vi-backward-kill-word
bindkey "^[^H" vi-backward-kill-word

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.dotnet/tools:$PATH"
export PATH="$HOME/Downloads/love.app/Contents/MacOS:$PATH"
export PATH="$HOME/.docker/bin:$PATH"

_repos() {
  cd "$HOME/source/repos/$@"
}

alias repos=_repos

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# mise - dev tool version manager (https://mise.jdx.dev)
eval "$(mise activate zsh)"

# bazelw tab-completion (reuse bazel completions for both "bazelw" and "./bazelw")
compdef bazelw=bazel './bazelw'=bazel 2>/dev/null

fpath=(/Users/cartercanedy/.docker/completions $fpath)
fpath=($HOME/.zfunc $fpath)
fpath=($HOME/.rustup/toolchains/stable-aarch64-apple-darwin/share/zsh/site-functions $fpath)
autoload -Uz compinit
compinit

set -o vi

complete -C '/usr/local/bin/aws_completer' aws
setopt HIST_IGNORE_SPACE

. <(gt completion)

