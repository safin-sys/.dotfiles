#!/bin/bash

# Friendly aliases for sinks. Each entry is "keyword|Label", matched
# (case-insensitively) against the sink description. First match wins;
# anything unmatched keeps its full description. Add your own here.
ALIASES=(
    "hdmi|Monitor"
    "displayport|Monitor"
    "fiio|Headphones"
    "starship|Speakers"
)

# Create an associative array
declare -A sinks

# Get the list of sinks and their descriptions
sink_info=$(pactl list sinks)

# Current default sink, so we can highlight it in the menu
current_sink=$(pactl get-default-sink 2>/dev/null)

# Retrieve the names and descriptions using sed
names=$(echo "$sink_info" | sed -n 's/.*Name: \(.*\)/\1/p')
descriptions=$(echo "$sink_info" | sed -n 's/.*Description: \(.*\)/\1/p')

# Populate the associative arrays
IFS=$'\n' read -r -d '' -a names_arr <<<"$names"
IFS=$'\n' read -r -d '' -a descriptions_arr <<<"$descriptions"

entries=()
selected_row=0
for ((i = 0; i < ${#descriptions_arr[@]}; i++)); do
    description="${descriptions_arr[$i]}"
    lower="${description,,}"

    # Pick an alias based on keywords in the description
    label="$description"
    for alias in "${ALIASES[@]}"; do
        if [[ "$lower" == *"${alias%%|*}"* ]]; then
            label="${alias#*|}"
            break
        fi
    done

    # Make sure duplicate labels stay unique so the lookup can't collide
    unique="$label"
    n=2
    while [ -n "${sinks[$unique]}" ]; do
        unique="$label ($n)"
        ((n++))
    done
    sinks["$unique"]="${names_arr[$i]}"

    entries+=("$unique")

    # Remember which row is the current default sink
    [ "${names_arr[$i]}" = "$current_sink" ] && selected_row=$i
done

label=$(printf '%s\n' "${entries[@]}" | rofi -dmenu -theme "$HOME/.config/rofi/audio.rasi" -selected-row "$selected_row")

if [ -n "${label}" ]; then
    pactl set-default-sink "${sinks[${label}]}" &&
        notify-send --icon=notification-audio-volume-high "Default Audio Sink" "${label}" ||
        notify-send --icon=dialog-error "Couldn't set default audio sink!"
else
    echo "No sink selected. Default audio sink unchanged."
fi
