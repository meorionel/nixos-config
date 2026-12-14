{ pkgs, ... }:

{
  programs.clash-verge = {
    enable = true;
    autoStart = true;

    # TUN 模式权限
    tunMode = true;

    # 后台服务模式
    serviceMode = true;
  };

  # TUN 模式需要调整反向路径过滤
  networking.firewall.checkReversePath = "loose";
}
