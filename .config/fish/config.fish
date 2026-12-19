function starship_transient_prompt_func
    starship module character
end

function init_prompt
    fastfetch

    fzf --fish | source
    zoxide init --cmd cd fish | source
    starship init fish | source
    enable_transience

    binds
end

if status is-interactive
    set -U fish_greeting
    switch $TERM
        case xterm-kitty
            init_prompt
        case tmux-256color
            init_prompt
        case alacritty
            init_prompt
    end
end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/dom/.lmstudio/bin
# End of LM Studio CLI section

