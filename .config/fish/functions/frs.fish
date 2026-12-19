function frs
    if test (pwd) = $HOME
        echo (set_color yellow)"Cannot run rg in home directory"(set_color normal)
        echo ""
        fish_prompt
        return
    end

    set -l rg 'rg --follow --hidden --ignore-case --line-number --with-filename --no-heading --color=always'
    echo "Recursively search directories for a regex pattern" | fzf \
        --ansi \
        --disabled \
        --delimiter ':' \
        --preview 'sh -c "[ \"{1}\" = \"no results\" ] || \"$HOME/.config/scripts/preview.sh\" rg {1} {2}"' \
        --preview-window "+{2}+3/2" \
        --bind "change:reload:$rg -- {q} || echo 'no results'" \
        --bind "alt-enter:become(lf {1}),enter:become(nvim {1} +{2})"
end
