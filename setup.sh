#!/bin/sh

#Script for setting up NixOS desktop

#nixos path
nixos_path="/etc/nixos"

if ((EUID != 0)); then
    echo "Start this script as root!"
    exit 1
fi


ln -sf "$PWD/configuration.nix" "$nixos_path/configuration.nix" #Config symlink
echo "Symlink to configuration.nix has been successfully created!"

chmod 777 "post_setup.sh"


#Switches the channel to the latest (NOTE: must update each time new stable channel comes!)
nix-channel --add "https://nixos.org/channels/nixos-26.11" nixos
nixos-rebuild switch --upgrade

echo "Run the symlink_setup.sh setup script after this to set defaults!"



