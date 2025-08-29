#!/bin/bash

awk -F'[][]' '/Left:/ { print $2 }' <(amixer sget Master) | tr -d '%' > ~/.config/eww/scripts/vol.txt
