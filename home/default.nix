{ config, pkgs, ... }:

{
  imports = [
    ./git.nix
    ./zsh.nix
    ./hyprland.nix
    ./foot.nix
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
}
