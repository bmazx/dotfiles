#!/bin/bash

wpdir=$HOME/.config/hypr/wallpapers

wp=$(ls $wpdir | sort -R | tail -1)
hyprctl hyprpaper reload ,"$wpdir/$wp"
