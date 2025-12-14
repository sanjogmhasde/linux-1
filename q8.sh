#!/bin/bash
pid="$1"

if kill -0 "$pid" 2>/dev/null; then
    kill "$pid" && echo "Process $pid terminated." || echo "Failed to terminate $pid."
else
    echo "No such process with PID $pid."
fi

