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

    # dev
    bun
    nodejs
    pnpm
    go
    gcc
  ];
}
