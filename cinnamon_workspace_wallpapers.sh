#!/bin/bash

# Exit immediately if we are not running inside the Cinnamon desktop environment
# the exact keyword Cinnamon uses for $XDG_CURRENT_DESKTOP is actually X-Cinnamon, but here we are searching for case insensitive, it's safer ;)
if [[ ! "${XDG_CURRENT_DESKTOP,,}" =~ "cinnamon" ]]; then
    exit 0
fi

# Define your wallpaper paths for each workspace here (Workspace 1 = index 0)
WALLPAPERS=(
    "$HOME/Pictures/my-wallpaper1.jpg"
    "$HOME/Pictures/my-wallpaper2.jpg"
    "$HOME/Pictures/my-wallpaper3.jpg"
    "$HOME/Pictures/my-wallpaper4.png"
    "$HOME/Pictures/my-wallpaper5.png"
    "$HOME/Pictures/my-wallpaper6.png"
)

# Monitor workspace changes instantly using xprop
xprop -root -spy _NET_CURRENT_DESKTOP | while read -r line; do
    # Extract the current workspace index (0 for Workspace 1, 1 for Workspace 2, etc.)
    WORKSPACE_IDX=$(echo "$line" | awk '{print $NF}')
    
    # Get the image path from the array based on the index
    WP_PATH="${WALLPAPERS[$WORKSPACE_IDX]}"
    
    # Apply the wallpaper if the file exists and the path isn't empty
    if [ -n "$WP_PATH" ] && [ -f "$WP_PATH" ]; then
        gsettings set org.cinnamon.desktop.background picture-uri "file://$WP_PATH"
        
        # Dark mode fallback (optional, ensures consistency across dark/light themes)
        gsettings set org.cinnamon.desktop.background picture-uri-dark "file://$WP_PATH"
    fi
done

