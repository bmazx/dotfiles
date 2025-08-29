#!/bin/bash

awk '/Left:/ { print $6 }' <(amixer sget Master) | tr -d '[]' > ~/.config/eww/scripts/mute.txt
