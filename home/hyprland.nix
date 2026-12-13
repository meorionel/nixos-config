{ pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;

    # 使用系统级安装的 Hyprland 和 Portal
    package = null;
    portalPackage = null;

    settings = {
      monitor = ",preferred,auto,1";

      "$mod" = "SUPER";

      bind = [
        "$mod, Return, exec, foot"
        "$mod, Q, killactive"
        "$mod SHIFT, E, exit"
      ];
    };
  };

  programs.foot.enable = true;
}
