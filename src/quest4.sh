!/bin/bash
# Quest 4 — stop the process ai_door_control

echo "Looking for a process..."
pgrep -fl ai_door_control.sh

echo "Stop the process..."
kill 3910701 2>/dev/null || kill -9 3910701 2>/dev/null

echo "Examination..."
pgrep -fl ai_door_control.sh || echo "The process has stopped."
