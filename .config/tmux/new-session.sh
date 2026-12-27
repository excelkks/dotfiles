#!/bin/sh
name="$1"
dir="$2"
if [ -n "$name" ]; then
    s=$(tmux new-session -d -P -F '#{session_name}' -s "$name" -c "$dir") || exit 1
else
    s=$(tmux new-session -d -P -F '#{session_name}' -c "$dir") || exit 1
fi
tmux switch-client -t "$s"
