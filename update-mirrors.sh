#!/bin/bash
notify-send -a "Mirror Update" "Updating mirrors..." "Fetching fastest mirrors"
sudo reflector \
    --latest 20 \
    --sort rate \
    --protocol https \
    --connection-timeout 2 \
    --save /etc/pacman.d/mirrorlist
sudo pacman -Syy
notify-send -a "Mirror Update" "Done!" "Mirrors updated successfully."
