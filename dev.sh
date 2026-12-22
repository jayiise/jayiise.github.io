#!/bin/sh

SESSION="jayiise-site"

if tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux switch-client -t "$SESSION"
    exit 0
fi

tmux new-session -d -s "$SESSION"

tmux send-keys -t "$SESSION:1" "nvim src" Enter

tmux new-window -t "$SESSION" -n terminal

tmux select-window -t "$SESSION:1"

tmux attach-session -t "$SESSION"
