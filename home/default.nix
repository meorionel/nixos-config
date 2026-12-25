{ config, pkgs, ... }:

{
  imports = [
    ./packages.nix
    ./git.nix
    ./zsh.nix
    ./hyprland.nix
    ./foot.nix
    ./caelestia.nix
    ./fcitx5.nix
    ./caelestia-colors.nix
    ./hyprfm.nix
    ./file-box.nix
    ../modules/cursors/default.nix
  ];

  home = {
    username = "meorion";
    homeDirectory = "/home/meorion";

    stateVersion = "26.11";

    packages = with pkgs; [
      fastfetch
    ];
  };

  programs.home-manager.enable = true;

  home.file.".nanorc".text = ''
    set tabsize 2
    set tabstospaces
    set autoindent
  '';
}
