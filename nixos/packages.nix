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
     #firefox
     vscodium
     steam
     heroic
     brave
   ];

   programs = {
    git.enable = true;
    #firefox.enable = true; BUG: inhibitor is not working as of writing this.  See the bug here: https://github.com/hyprwm/hypridle/issues/197
   };
   services.hypridle.enable = true;

}
