#!/bin/sh

#Script for setting up NixOS desktop

#nixos path
nixos_path="/etc/nixos"

#.config path
config_hypr="$HOME/.config/hypr"

#Create symlinks

ln -sf "$PWD/configuration.nix" "$nixos_path/configuration.nix" #Config symlink
echo "Symlink to configuration.nix has been successfully created!"

ln -sf "$PWD/hyprland/hyprland.lua" "$config_hypr/hyprland.lua" #Hyprland config
echo "Symlink to hyprland.lua has been successfully created!"

ln -sf "$PWD/hyprland/noctalia.lua" "$config_hypr/noctalia.lua" #Color sheet
echo "Symlink to noctalia color sheet has been successfully created!" 


