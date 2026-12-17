{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # cli
    zip
    unzip

    #gui
    vscodium
    google-chrome
    clash-verge-rev
    android-studio
    bruno

    # dev
    bun
    nodejs
    pnpm
    go
    gcc
    android-tools
  ];
}
