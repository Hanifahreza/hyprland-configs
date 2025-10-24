#!/bin/bash

# Get the currently focused window id
focused_window=$(hyprctl activewindow)

# Use 'pactl' to list all sink inputs and find the one related to the active window
# This assumes the window's audio output is linked to a specific sink input
sink_input=$(pactl list sink-inputs | grep -B 10 "application.id = \"$focused_window\"" | grep -oP 'Sink Input #\K\d+')

# If a sink input is found, mute it
if [ -n "$sink_input" ]; then
    pactl set-sink-input-mute "$sink_input" toggle
else
    echo "No audio found for window: $focused_window"
fi
