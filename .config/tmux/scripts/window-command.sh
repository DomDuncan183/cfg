#!/usr/bin/env dash
set -eu

tty=$1
pane_pid=$2
label=$3
delay=${4:-1}
pending=
age=0

# Keep this job alive so tmux can read new labels without losing the debounce
# state. Three one-second samples give a command two seconds to settle.
printf '%s\n' "$label"
while :; do
    candidate=$(ps -t "$tty" -o pid=,ppid=,pgid=,tpgid=,stat=,comm= | awk -v root="$pane_pid" '
        {
            pid = $1
            parent[pid] = $2
            foreground[pid] = ($3 == $4 && $5 !~ /[TZ]/)
            for (i = 0; i < 5; i++) sub(/^[[:space:]]*[^[:space:]]+[[:space:]]*/, "")
            sub(/^.*\//, "")
            sub(/^-/, "")
            name[pid] = $0
        }
        END {
            best = -1
            for (pid in name) {
                if (!foreground[pid]) continue
                depth = 0
                ancestor = pid
                while (ancestor != root && ancestor in parent && depth < 100) {
                    ancestor = parent[ancestor]
                    depth++
                }
                if (ancestor == root && (depth > best || (depth == best && pid + 0 > chosen + 0))) {
                    chosen = pid
                    best = depth
                }
            }
            if (best >= 0) printf "%s:%s", chosen, name[chosen]
        }
    ')

    if [ -n "$candidate" ]; then
        if [ "$candidate" = "$pending" ]; then
            age=$((age + 1))
        else
            pending=$candidate
            age=0
        fi
        if [ "$age" -ge "$delay" ] && [ "$label" != "${candidate#*:}" ]; then
            label=${candidate#*:}
            printf '%s\n' "$label"
        fi
    else
        pending=
        age=0
    fi
    sleep 1
done
