#!/bin/sh

# Get mute status and volume
mute_status=$(pactl get-sink-mute @DEFAULT_SINK@)
volume=$(pactl get-sink-volume @DEFAULT_SINK@ | sed -n 's/.*\/ *\([0-9]\+\)%.*/\1/p')

# Set icon based on mute status
case "$mute_status" in
    *"yes"*) icon="󰝟" ;;  # Muted
    *"no"*)  icon="" ;;  # Not muted
    *)       icon="?"      ;;  # Fallback
esac

# Print icon and volume
printf "%s %s%%" "$icon" "$volume"
