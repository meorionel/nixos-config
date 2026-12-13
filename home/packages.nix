{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # cli
    zip
    unzip

    #gui
    vscodium
    firefox
  ];
}
