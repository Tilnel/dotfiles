# Lines configured by zsh-newuser-install
setopt PROMPT_SUBST

ps=$'%{\033[36m%}%n%{\033[m%}@%{\033[32m%}%m:%{\033[m%}%~%{\033[m%}\$ '
prompt() {
  print -r -- $ps
}
PROMPT='$(prompt)'
PATH=$HOME/.local/bin:$PATH

SAVEHIST=1000000
HISTFILE=~/.zsh_eternal_history
HISTSIZE=1000000
HISTTIMEFORMAT="[%F %T] "
setopt appendhistory

alias ls='exa'
# alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias ll='ls -alF'
alias la='ls -a'

alias vimfzf='vim $(fzf)'
alias pcat='pygmentize'

alias ref='source ~/.zshrc'

alias rm='trash'

statistics() {
    HISTTIMEFORMAT="" history $1|awk '{print $2}'|awk 'BEGIN {FS="|"} {print $1}'|sort|uniq -c|sort -rn|head -30
}

unset_proxy() {
  unset http_proxy https_proxy socks_proxy HTTP_PROXY HTTPS_PROXY SOCKS_PROXY
}

set_proxy() {
  export HTTP_PROXY="HTTP_PROXY_SUBSTITUTE"
  export http_proxy="HTTP_PROXY_SUBSTITUTE"
  export HTTPS_PROXY="HTTP_PROXY_SUBSTITUTE"
  export https_proxy="HTTP_PROXY_SUBSTITUTE"
  export SOCKS_PROXY="SOCKS_PROXY_SUBSTITUTE"
  export socks_proxy="SOCKS_PROXY_SUBSTITUTE"
}

randb() {
  printf "%d" "0x$(head -c 1 /dev/random | xxd -plain)"
}

set -o vi

# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename "$HOME/.zshrc"
autoload -Uz compinit
compinit

zstyle ':completion:*' menu yes select
zmodload zsh/complist
zmodload zsh/regex
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit
### End of Zinit's installer chunk
