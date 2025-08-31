# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
#if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
#fi

source ~/powerlevel10k/powerlevel10k.zsh-theme

fastfetch

export _JAVA_AWT_WM_MONREPARENTING=1

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

#aiases

alias cat='/usr/bin/bat'
alias catn='/usr/bin/cat'
alias ls='/usr//bin/lsd'
alias lsn='/usr/bin/ls'
#alias nano='micro'
alias ..='cd ..'
alias cl='clear'
alias nmap='sudo nmap -sC -sV'
alias pacman='sudo pacman -S'
alias red='python3 ~/repos/RedTiger-Tools/RedTiger.py'
alias kill-me='sudo shutdown now'

source /usr/share/zsh-plugins/sudo.plugin.zsh
source /usr/share/zsh-plugins/zsh-autosuggestions.zsh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Ruta del archivo de historial
HISTFILE=~/.zsh_history

# Número de líneas del historial en memoria y en el archivo
HISTSIZE=1000
SAVEHIST=2000

# Opciones de historial
setopt APPEND_HISTORY             # Añade comandos al archivo en vez de sobrescribirlo
setopt HIST_IGNORE_DUPS           # Ignora duplicados consecutivos
setopt SHARE_HISTORY              # Comparte historial entre terminales
setopt INC_APPEND_HISTORY         # Añade comandos al historial inmediatamente
setopt HIST_REDUCE_BLANKS         # Elimina espacios innecesarios
