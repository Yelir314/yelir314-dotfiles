{config, pkgs, ...}:

{
    environment.systemPackages = with pkgs; [
     
     #System configuration
     hyprland
     ghostty
     noctalia
     greetd
     nemo
     fastfetch
     hypridle
    

     #Version control
     git
     
     #General software
     firefox
     vscodium
     steam
     heroic
     #brave
   ];

   programs = {
    git.enable = true;
    firefox.enable = true; 
   };
   services.hypridle.enable = true;

}
