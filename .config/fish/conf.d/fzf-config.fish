set -gx FZF_DEFAULT_COMMAND "fd --hidden --strip-cwd-prefix --exclude .git"

set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_CTRL_T_OPTS "--preview '$HOME/.config/scripts/preview.sh fzf {}' --preview-window=right,50% --height 100%"

set -gx FZF_ALT_C_COMMAND 'fd --type=d --hidden --strip-cwd-prefix --exclude .git'
set -gx FZF_ALT_C_OPTS "--preview '$HOME/.config/scripts/preview.sh fzf {}'"

function _fzf_compgen_path
    fd --hidden --exclude .git . $argv
end

function _fzf_compgen_dir
    fd --type d --hidden --exclude .git . $argv
end

function _fzf_comprun
    set command $argv[1]
    set argv $argv[2..-1]

    switch $command
        case cd
            fzf --preview "eza --tree --color=always {} | head -200" $argv
        case ssh
            fzf --preview "dig {}" $argv
        case '*'
            fzf --preview "$HOME/.config/scripts/preview.sh fzf {}" $argv
    end
end
