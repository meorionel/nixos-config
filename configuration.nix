# 在此文件中定义系统配置和需要安装的软件包。
# 可通过 man configuration.nix、nixos-help 或 https://search.nixos.org/options 查阅帮助。

{ config, pkgs, ... }:

{
  # ====================================================================
  # 硬件配置与模块导入
  # ====================================================================

  imports = [
    ./hardware-configuration.nix
    ./modules/desktop.nix
    ./modules/clash-verge.nix
    ./modules/fonts/fonts.nix
    ./modules/postgresql.nix
  ];

  # ====================================================================
  # 系统引导
  # ====================================================================

  # 使用 systemd-boot 引导系统，并允许写入 EFI 变量。
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # ====================================================================
  # 网络与代理
  # ====================================================================

  networking.hostName = "seirA";
  networking.networkmanager.enable = true;
  # 如需使用 wpa_supplicant 管理无线网络，可启用以下选项。
  # networking.wireless.enable = true;

  # 系统代理和无需代理的地址
  networking.proxy.default = "http://127.0.0.1:7897";
  networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # ====================================================================
  # 远程访问与防火墙
  # ====================================================================

  # 启用 OpenSSH 服务，并在防火墙中放行 SSH 端口。
  services.openssh.enable = true;
  networking.firewall.allowedTCPPorts = [ 22 5173 3000 38457 ];
  networking.firewall.allowedUDPPorts = [ 5353 ];
  # 也可以完全关闭防火墙。
  # networking.firewall.enable = false;

  # ====================================================================
  # Nix 与软件包管理
  # ====================================================================

  # Nix 镜像源和实验性功能
  nix.settings.substituters = [ "https://mirrors.ustc.edu.cn/nix-channels/store" ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # 允许安装非自由软件包。
  nixpkgs.config.allowUnfree = true;

  # 系统级软件包
  # 可在 https://search.nixos.org/ 搜索软件包和配置选项。
  # environment.systemPackages = with pkgs; [
  #   git
  # ];

  # ====================================================================
  # 时区、语言与键盘布局
  # ====================================================================

  # 时区、默认语言和地区格式
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "zh_CN.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "zh_CN.UTF-8";
    LC_IDENTIFICATION = "zh_CN.UTF-8";
    LC_MEASUREMENT = "zh_CN.UTF-8";
    LC_MONETARY = "zh_CN.UTF-8";
    LC_NAME = "zh_CN.UTF-8";
    LC_NUMERIC = "zh_CN.UTF-8";
    LC_PAPER = "zh_CN.UTF-8";
    LC_TELEPHONE = "zh_CN.UTF-8";
    LC_TIME = "zh_CN.UTF-8";
  };

  # X11 键盘布局
  services.xserver.xkb = {
    layout = "cn";
    variant = "";
  };

  # ====================================================================
  # 用户与程序
  # ====================================================================

  # 启用 Zsh 并将其设为用户的登录 Shell。创建账户后请用 passwd 设置密码。
  programs.zsh.enable = true;
  users.users."meorion" = {
    isNormalUser = true;
    description = "Meorion";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
    packages = with pkgs; [ ];
  };

  # 部分程序需要 SUID 包装器、额外配置或在用户会话中启动。
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # 启用 GVFS
  services.gvfs.enable = true;

  # ====================================================================
  # 字体与 Qt 主题
  # ====================================================================

  fonts.packages = with pkgs; [
    maple-mono.NF-CN
  ];
  fonts.fontconfig.enable = true;
  fonts.fontconfig.defaultFonts = {
    monospace = [
      "Maple Mono NF CN"
    ];
  };

  # Qt 图标主题和菜单图标
  programs.qtengine = {
    enable = true;

    config = {
      theme = {
        iconTheme = "Papirus-Dark";
      };

      misc = {
        menusHaveIcons = true;
      };
    };
  };

  environment.sessionVariables.QT_QPA_PLATFORMTHEME = "qtengine";

  # ====================================================================
  # 配置备份与系统兼容性
  # ====================================================================

  # 保存配置文件副本，并在 /run/current-system/configuration.nix 创建指向它的链接，
  # 方便在误删配置文件后恢复。
  # system.copySystemConfiguration = true;

  # 此值记录本机首次安装的 NixOS 版本，用于兼容旧版系统创建的应用数据（如数据库）。
  # 即使升级了系统，绝大多数用户也应保留初始值。
  #
  # 此值不会影响系统和软件包使用的 Nixpkgs 版本，修改它也不会升级系统。
  # 升级方法见 https://nixos.org/manual/nixos/stable/#sec-upgrading
  # 此值低于当前发行版并不意味着系统已过时、已停止支持或存在安全漏洞。
  #
  # 只有在逐项检查修改此值带来的配置变化并完成相应的数据迁移后，才可更改此值。
  # 详情请查阅 man configuration.nix 或 https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion
  system.stateVersion = "26.11";
}
