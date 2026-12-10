alias ls='ls --color=auto'
alias l1='lsd -1F'
alias ll='lsd -lF'
alias lla='lsd -alF'
alias grep='grep --color=auto'

PS1='[\u@\h \W]\$ '

# command -v neofetch >/dev/null 2>&1 && clear && neofetch

# Oh-My-Posh Config
# eval "$(starship init bash)"
if command -v oh-my-posh >/dev/null 2>&1; then
  eval "$(oh-my-posh init bash --config "$HOME/.config/ohmyposh/xero.omp.json")"
fi
