#!/bin/bash

SESSION="ai"

# Start session detached
tmux new-session -d -s $SESSION
tmux rename-window -t $SESSION:0 "agents"

# Step 1: Create 4 columns (Panes 0, 1, 2, 3)
for i in {1..3}; do
  tmux split-window -h -t $SESSION:0
done

# Space the 4 columns evenly before splitting them vertically
tmux select-layout -t $SESSION:0 even-horizontal

# Step 2: Split each column vertically in REVERSE order
# Going backwards (3 down to 0) ensures the pane IDs to the left 
# stay perfectly intact while we cut them in half.
for i in 3 2 1 0; do
  tmux split-window -v -t $SESSION:0.$i
done

AGENTS=("claude" "codex" "gemini" "forge" \
        "opencode" "kilo" "pi" "qodercli")

# Send commands. Because we split vertically, the panes are numbered:
# Col 1: [0] [1], Col 2: [2] [3], Col 3: [4] [5], Col 4: [6] [7]
for i in "${!AGENTS[@]}"; do
  tmux send-keys -t $SESSION:0.$i "${AGENTS[$i]}" C-m
done

# Run web terminal
exec ttyd --writable --interface 0.0.0.0 --port 7681 --client-option 'fontSize=12' tmux attach -t $SESSION