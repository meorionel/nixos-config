{ inputs, pkgs, ... }:

{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  programs.caelestia = {
    enable = true;
    systemd.enable = false;
    cli.enable = true;

    settings = {
      general.idle = {
        lockBeforeSleep = true;
        inhibitWhenAudio = true;
        inhibitWhenCharging = true;

        timeouts = [
          {
            timeout = 300;
            idleAction = "lock";
          }
          {
            timeout = 600;
            idleAction = "dpms off";
            returnAction = "dpms on";
          }
          {
            timeout = 1800;
            idleAction = [ "systemctl" "suspend" ];
          }
        ];
      };
    };
  };

  home.packages = with pkgs; [
    cliphist
    wl-clipboard
    brightnessctl
    playerctl
    libnotify
    qtengine
    papirus-icon-theme
  ];

  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "qtengine";
  };
}
