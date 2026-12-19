zstyle :compinstall filename "$HOME/.config/zsh/.zshrc"

# Share command history across running shells, including tmux windows.
HISTFILE="$HOME/.config/zsh/.histfile"
HISTSIZE=100000
SAVEHIST=50000
unsetopt INC_APPEND_HISTORY INC_APPEND_HISTORY_TIME
setopt SHARE_HISTORY
bindkey -e

setopt HIST_IGNORE_ALL_DUPS
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
autoload -Uz compinit && compinit
autoload -U select-word-style && select-word-style bash

dir="$HOME/.config/zsh"
case "$TERM" in
"xterm-kitty" | \
"alacritty" | \
"tmux-256color" | \
"wezterm")
    source <(starship init zsh)
    source <(fzf --zsh)

    fastfetch
    source "$dir/zsh-autosuggestions/zsh-autosuggestions.zsh"
    source "$dir/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
    ;;
*)
    PS1="[%n@%m %1~]%(!.#.$) "
    ;;
esac

source <(zoxide init zsh)
source "$dir/alias.zsh"
source "$dir/functions.zsh"
source "$dir/fzf.zsh"
export MANPAGER="sh -c 'awk '\''{ gsub(/\x1B\[[0-9;]*m/, \"\", \$0); gsub(/.\x08/, \"\", \$0); print }'\'' | bat -p -lman'"

bindkey -s '^o' 'lfcd^M'

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
