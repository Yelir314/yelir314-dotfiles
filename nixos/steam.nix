{config, pkgs, ...}:

{
    programs.steam = {
        enable = true;
        extraPackages = with pkgs; [
           hidapi

        ];
        extraCompatPackages = with pkgs; [
            proton-ge-bin
        ];
    };
}