typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    archlinux
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

alias ls='lsd'
alias l='ls -l'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'

source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# Pacman & AUR aliases
alias up='doas pacman -Syu'
alias ins='doas pacman -S'
alias remove='doas pacman -Rns'
alias search='pacman -Ss'
alias update='doas pacman -Syu && yay -Syu'
alias yin='yay -S'
alias yup='yay -Syu'
alias ysearch='yay -Ss'

# Dev shortcuts
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push origin main'
alias gpp='git pull && git push origin main'
alias gss='git status'
alias gcc='git add . && git commit -m'
alias gl='git log --oneline --graph --decorate'

# Utils
alias pingg='ping google.com'
alias q='pacman -Ss'

# Custom
alias mx='chmod a+x'
alias 000='chmod -R 000'
alias 644='chmod -R 644'
alias 666='chmod -R 666'
alias 755='chmod -R 755'
alias 777='chmod -R 777'
alias h="history | grep "
alias p="ps aux | grep "
alias home='cd ~'
alias cd..='cd ..'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias bd='cd "$OLDPWD"'
alias sudo='doas'
alias ps='ps auxf'
alias da='date "+%Y-%m-%d %A %T %Z"'
alias cp='cp -i'
alias mv='mv -i'
alias rm='trash -v'
alias mkdir='mkdir -p'
alias co="code ."

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Welcome screen (Pokemon colors + fastfetch)
if [[ -o interactive ]]; then
  sleep 0.05
  pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -
fi
