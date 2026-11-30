#!/bin/bash

# Adjust the path to wherever your kmcaster.jar is located
KMCASTER_DIR="$HOME/Applications"

cd "$KMCASTER_DIR" || exit 1
# -d 50 sets the overlay height in pixels (default is much larger)
java -jar "kmcaster.jar" -d 50

