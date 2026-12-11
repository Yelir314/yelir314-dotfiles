#!/bin/sh

#.config path
config_hypr="$HOME/.config/hypr"

#Hyprland path
hypr_path="$PWD/hyprland"

ln -sf "$hypr_path/hyprland.lua" "$config_hypr/hyprland.lua" #Hyprland config
echo "Symlink to hyprland.lua has been successfully created!"

ln -sf "$hypr_path/noctalia.lua" "$config_hypr/noctalia.lua" #Color sheet
echo "Symlink to noctalia color sheet has been successfully created!" 

#Hyprland icons
mkdir "$HOME/.local/share/icons"
tar -zxvf "$hypr_path/Nordzy-hyprcursors.tar.gz" -C "$HOME/.local/share/icons"

echo "Icon pack applied! Reboot to apply!"