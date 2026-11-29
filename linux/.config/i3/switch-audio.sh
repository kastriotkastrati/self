#!/bin/sh

set -- $(pactl list short sinks | awk '$2 ~ /^user-/ { print $2 }')

if pactl get-sink-mute "$1" | grep -q yes; then
    on=$1 off=$2
else
    on=$2 off=$1
fi

pactl set-sink-mute "$on" 0
pactl set-sink-mute "$off" 1
if pactl get-sink-mute "$off" | grep -q no; then
    timeout 0.3 paplay -d "$off" --raw /dev/zero
    pactl set-sink-mute "$off" 1
fi
dunstify -t 1500 "audio: ${on#user-}"
