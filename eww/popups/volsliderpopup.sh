#!/bin/bash

COMMAND="eww open volslider"
TIMEOUT=3
PID_FILE="/tmp/volslider.pid"
TIMER_FILE="/tmp/volslider.timer"
KILL_COMMAND="eww close volslider"


start_command() {
    $COMMAND &
    echo $! > "$PID_FILE"
}

start_timer() {
    (
        sleep "$TIMEOUT"
        if [ -f "$PID_FILE" ]; then
            kill "$(cat "$PID_FILE")" 2>/dev/null
            rm -f "$PID_FILE"
        fi
        $KILL_COMMAND
        rm -f "$TIMER_FILE"
    ) &
    echo $! > "$TIMER_FILE"
}

reset_timer() {
    if [ -f "$TIMER_FILE" ]; then
        kill "$(cat "$TIMER_FILE")" 2>/dev/null
        rm -f "$TIMER_FILE"
    fi
    start_timer
}

# start command only if not already running
if [ ! -f "$PID_FILE" ]; then
    start_command
fi

# reset the timeout if already running
reset_timer
