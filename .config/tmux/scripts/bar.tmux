#!/usr/bin/env dash
set -eu

# Palette. tmux expands the conditional colours whenever the bar refreshes.
background=default
foreground=white
surface='#2e2e38'
ink=black
window_accent='#{?window_active,yellow,blue}'
session_accent='#{?client_prefix,red,green}'
# A new command must stay active this many seconds before its label appears.
command_delay=2
# fill=default means no clearing in tmux; terminal explicitly clears using
# the terminal background while preserving its colour and transparency.
message_fill=$background
[ "$message_fill" != default ] || message_fill=terminal

# A coloured segment with slanted edges: segment COLOUR TEXT.
segment() {
    printf '#[fg=%s,bg=%s]█#[fg=%s,bg=%s]%s#[fg=%s,bg=%s]█' \
        "$1" "$background" "$ink" "$1" "$2" "$1" "$background"
}

# A window has a muted name followed by a coloured index.
window() {
    printf '#[fg=%s,bg=%s]█#[fg=%s,bg=%s]%s ' \
        "$surface" "$background" "$foreground" "$surface" "$1"
    printf '#[fg=%s,bg=%s]█#[fg=%s,bg=%s]%s#[fg=%s,bg=%s]█' \
        "$window_accent" "$surface" "$ink" "$window_accent" "$2" \
        "$window_accent" "$background"
}

# Edit or reorder the segments here. Keep tmux formats single-quoted so the
# shell leaves them for tmux to expand; date formats are expanded by tmux too.
status_right="$(
    segment pink '  #{host_short}'
    segment "$session_accent" '  #{session_name}'
    segment blue '  %Y-%m-%d'
    segment magenta '  %H:%M'
)"
# The helper follows foreground descendants and debounces label changes.
window_label='#(dash "$HOME/.config/tmux/scripts/window-command.sh" "#{pane_tty}" "#{pane_pid}" "#{pane_current_command}" '"$command_delay"')'
window_format=$(window "$window_label" '#{window_index}')

# Apply everything in one tmux invocation. Both window states use the same
# format; window_active selects the accent colour above.
tmux set-option -g status-style "bg=$background,fg=$foreground" \; \
    set-option -g mode-style "bg=$background" \; \
    set-option -g message-style "bg=$background,fg=$foreground,fill=$message_fill,width=100%" \; \
    set-option -g message-command-style "bg=$background,fg=$foreground,fill=$message_fill,width=100%" \; \
    set-option -gw window-status-current-style none \; \
    set-option -g status-left-length 100 \; \
    set-option -g status-right-length 100 \; \
    set-option -g status-left '' \; \
    set-option -g status-right "$status_right" \; \
    set-option -gw window-status-format "$window_format" \; \
    set-option -gw window-status-current-format "$window_format"
