#!/bin/bash


brightnessctl i | awk '/Current brightness/ {print $4}' | tr -d '()%' > ~/.config/eww/scripts/brightness.txt
