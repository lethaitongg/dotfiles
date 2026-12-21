# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=150
SAVEHIST=1000

# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/long/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

bindkey -e
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^x^e' edit-command-line

alias vim=nvim
alias v=vim
alias gitdot="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"
