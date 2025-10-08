#!/bin/bash

COMMAND="eww open powermenu"
PID_FILE="/tmp/powermenu.pid"
KILL_COMMAND="eww close powermenu"

# start command only if not already running
if [ ! -f "$PID_FILE" ]; then
    $COMMAND &
    echo $! > "$PID_FILE"
else
    kill "$(cat "$PID_FILE")" 2>/dev/null
    rm -f "$PID_FILE"
    if [ -f "$TIMER_FILE" ]; then
        kill "$(cat "$TIMER_FILE")" 2>/dev/null
        rm -f "$TIMER_FILE"
    fi
    $KILL_COMMAND
fi
