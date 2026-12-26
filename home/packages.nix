{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # cli
    zip
    unzip
    appimage-run

    #gui
    vscodium
    google-chrome
    clash-verge-rev
    android-studio
    bruno
    dbeaver-bin
    nsis

    # dev
    bun
    nodejs
    pnpm
    go
    gcc
    android-tools
  ];
}
