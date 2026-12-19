#!/bin/dash

cmd="$1"
cur=$(tmux display-message -p '#I')
case "$cmd" in
  next)
    next=$((cur + 1))
    ;;
  prev)
    next=$((cur - 1))
    ;;
  *)
    echo "Usage: $0 {next|prev}" >&2
    exit 1
    ;;
esac

if tmux list-windows -F '#I' | grep -q "^$next\$"; then
  tmux swap-window -d -t $next
else
  tmux move-window -t $next
fi
