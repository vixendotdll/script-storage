#!/usr/bin/env bash

# argv bullshit
if ! command -v xcowsay &> /dev/null; then
    echo "xcowsay is required, please install it"
    exit 1
fi
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo -e "usage: cow-invasion [TEXT]\n\nuses xcowsay to invade your screen"
    exit 0
fi
msg="${1:-hi}"

# the actual part that does the invasion
while true; do
    echo "$msg" | xcowsay &
    sleep 0.5
done
