# Dotfiles for NixOS

This repository hosts my personal dotfiles for my NixOS setup.  This allows my entire system to be restored at any point in the future in case of catastrophe.
---
# 1. Instructions

## To Setup (MODIFY DECEMBER 11th)
1. Install Nix OS on target computer (my case would be desktop)
2. In the /etc/nixos/configuration.nix, add Git and enable it with ``programs.enable.git = true``
3. Go to ``$HOME`` and run ``git clone https://github.com/Yelir314/yelir314-dotfiles``
4. Change to that directory, and run ``sudo chmod u+x ./setup.sh``
5. Run setup.sh as root and as non-root
6. Finally, run ``sudo nixos-rebuild switch`` and reboot
7. Congrats, you have setup the system!

## To Contribute
1. Run ``ssh-keygen`` to create SSH key
2. Run ``cat {insert file name}`` which ``ssh-keygen`` generated
3. Go to Github, and add the key to it under Settings -> Add SSH/GPG Key
4. Congrats, you can now commit to the repository for yourself!
---
# 2. Stack
- **Shell**: Noctalia
- **Browser**: Firefox
- **Terminal**: kitty
- **Window Manager**: Hyprland
- **Greeter**: tuigreet
---
# 3. AI Disclosure
The philosophy behind this was to use tools and skills that weren't vibe-coded/AI coded.  AI was used to find answers to my questions and troubleshoot problems, but everything here is written by me.  Basically: I treated AI as an enhanced search engine, and didn't get it to write my configs.  If I don't know what my configurations do, then I am in the dark if bad things start happening or if I have to troubleshoot problems myself 😉. 
