# Dotfiles for Personal Nix OS Setup

# 1. Instructions

## To Setup
1. Install Nix OS on target computer
2. Navigate to ``/etc/nixos/configuration.nix``, add ``git`` to environment packages, and enable it with ``programs.enable.git = true``
3. Go to ``$HOME`` and run ``git clone https://github.com/Yelir314/yelir314-dotfiles``
4. ``cd yelir314-dotfiles``, and run ``sudo ./setup.sh``
5. Run ``./post_setup.sh`` as user
6. Reboot, and volia!  System is ready to go!

## To Contribute
1. Run ``ssh-keygen`` to create SSH key
2. Run ``cat .ssh/id_ed25519.pub`` which ``ssh-keygen`` generated
3. Go to Github, and add the key to it under Settings -> Add SSH/GPG Key
4. Congrats, you can now commit to the repository for yourself!

## Things to Manually Configure
- [ ] Github credentials - no support natively in Nix OS without Home Manager
    - ``git config --global user.name <enter name>`` & ``git config --global user.email <enter email>``
- [ ] Uncomment in ``configuration.nix`` and ``graphics.nix`` necessary configurations for GPUs/applications
---
# 2. Stack
- **Window Manager**: Hyprland - love tiling window managers
- **Login manager**: tuigreet - simple, yet effective.  Also has built-in Matrix mode!
- **Desktop Shell**: Noctalia - includes everything that I would want, and works seamless.  Previously tried doing it myself, and ended up making a mess.  This minimizes all of that.
- **Browser**: Firefox - love the fox
- **Terminal**: ghostty - did it for the logo
---
# 3. Showcase
<img width="809" height="392" alt="image" src="https://github.com/user-attachments/assets/e2e6ebcc-e167-400a-9d65-72733533363f" />
<img width="892" height="424" alt="image" src="https://github.com/user-attachments/assets/01e723cf-f6a9-40fd-8d8b-62dd7072112b" />

---
# 4. AI Disclosure
The philosophy behind this was to use tools and skills that weren't vibe-coded/AI coded to teach myself about declarative, immutable atomic systems like Nix OS.  AI was used to find answers to my questions and troubleshoot problems, but everything here is written by me.  Basically: I treated AI as an enhanced search engine and didn't use it to write entire configuration files/documentation. 
