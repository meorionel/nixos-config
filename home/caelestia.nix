{ inputs, pkgs, ... }:

{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  programs.caelestia = {
    enable = true;
    systemd.enable = false;
    cli.enable = true;
  };

  home.packages = with pkgs; [
    cliphist
    wl-clipboard
    brightnessctl
    playerctl
    libnotify
  ];
}
