{config, pkgs, ...}:

{
    environment.systemPackages = with pkgs; [
     
     #System configuration
     hyprland
     ghostty
     noctalia
     greetd
     thunar
     rofi
     fastfetch

     #Version control
     git
     
     #General software
     firefox
     vscodium
    # steam
    # heroic
   ];

   programs = {
    noctalia.enable = true;
    git.enable = true;
    firefox.enable = true;
    
    thunar.enable = true;
    thunar.plugins = with pkgs; [
        thunar-volman

    ];
   };

}