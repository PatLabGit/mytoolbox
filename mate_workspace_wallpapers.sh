#!/bin/bash

# Exit immediately if we are not running inside the MATE desktop
if [ "$XDG_CURRENT_DESKTOP" != "MATE" ]; then
    exit 0
fi

# Define your wallpaper paths for each workspace here
WALLPAPERS=(
    "$HOME/Pictures/my-wallpaper1.jpg"
    "$HOME/Pictures/my-wallpaper2.jpg"
    "$HOME/Pictures/my-wallpaper3.jpg"
    "$HOME/Pictures/my-wallpaper4.png"
    "$HOME/Pictures/my-wallpaper5.png"
    "$HOME/Pictures/my-wallpaper6.png"
)

# === STARTUP FIX: Match the wallpaper to the initial boot workspace ===
START_LINE=$(xprop -root _NET_CURRENT_DESKTOP)
START_WORKSPACE=${START_LINE##* }
START_IMAGE="${WALLPAPERS[$START_WORKSPACE]}"
if [ -f "$START_IMAGE" ]; then
    dconf write /org/mate/desktop/background/picture-filename "'$START_IMAGE'"
fi
# =====================================================================

# Use xprop to "spy" on the active desktop event property.
# This loop blocks and consumes 0% CPU until a switch happens.
xprop -root -spy _NET_CURRENT_DESKTOP | while read -r line; do

    # Extract the workspace number from the event output but $seq is not a good awk command
    # CURRENT_WORKSPACE=$(echo "$line" | awk '{print $seq}')
    CURRENT_WORKSPACE=${line##* }

    # Pick the corresponding wallpaper from the array
    IMAGE="${WALLPAPERS[$CURRENT_WORKSPACE]}"

    # If the image path exists, update the MATE background instantly
    if [ -f "$IMAGE" ]; then
        dconf write /org/mate/desktop/background/picture-filename "'$IMAGE'"
    fi
done
