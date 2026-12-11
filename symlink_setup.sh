#!/bin/sh

#.config path
config_hypr="$HOME/.config/hypr"

ln -sf "$PWD/hyprland/hyprland.lua" "$config_hypr/hyprland.lua" #Hyprland config
echo "Symlink to hyprland.lua has been successfully created!"

ln -sf "$PWD/hyprland/noctalia.lua" "$config_hypr/noctalia.lua" #Color sheet
echo "Symlink to noctalia color sheet has been successfully created!" 

