export PATH="$HOME/.npm-global/bin:$PATH"
export PATH="/usr/bin:$PATH"
#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
[ -r /home/ambivert/.config/byobu/prompt ] && . /home/ambivert/.config/byobu/prompt   #byobu-prompt#
fastfetch
export PATH=~/.npm-global/bin:$PATH
