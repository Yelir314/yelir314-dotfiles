#!/bin/sh

#.config path
config_hypr="$HOME/.config/hypr"

#Hyprland path
hypr_path="$PWD/hyprland"

if ((EUID == 0)); then
    echo "Start this script as a regular user!"
    exit 1
fi

#Hyprland config
ln -sf "$hypr_path/hyprland.lua" "$config_hypr/hyprland.lua"
echo "Symlink to hyprland.lua has been successfully created!"

#Hyprland config - keybinds
ln -sf "$hypr_path/bind_hyprland.lua" "$config_hypr/bind_hyprland.lua"
echo "Symlink to bind_hyprland.lua has been successfully created!"

#Hyprland config - animations
ln -sf "$hypr_path/animation_hyprland.lua" "$config_hypr/animation_hyprland.lua"
echo "Symlink to animation_hyprland.lua has been successfully created!"

#Hyprland config - hypridle
ln -sf "$hypr_path/hypridle.conf" "$config_hypr/hypridle.conf"
echo "Symlink to hypridle.conf has been successfully created!"

#Noctalia color pallette config
ln -sf "$hypr_path/noctalia.lua" "$config_hypr/noctalia.lua"
echo "Symlink to noctalia color sheet has been successfully created!" 

#Hyprland icons
mkdir "$HOME/.local/share/icons"
tar -zxvf "$hypr_path/Nordzy-hyprcursors.tar.gz" -C "$HOME/.local/share/icons"
echo "Icon pack applied! Reboot to apply!"

#Noctalia customization settings
cp "$PWD/hyprland/noctalia-config.toml" "$HOME/.config/noctalia/"
echo "Noctalia configuration has been moved!  Make sure to update every time you modify the config!"

#Git credentials getting set up
read -r -p "Enter Git name you want to use: " git_user
git config --global user.name "$git_user"
read -r -p "Enter Git email you want to use: " git_email
git config --global user.email "$git_email"

echo "Git credentials have been setup.  You can contribute now!"