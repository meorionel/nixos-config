{ pkgs, ... }:

{
  # 图形登录管理器
  programs.regreet.enable = true;

  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # 权限认证
  security.polkit.enable = true;
}
