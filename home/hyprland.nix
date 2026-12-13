{ pkgs, ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;

    package = null;
    portalPackage = null;

    configType = "lua";

    extraConfig = ''
      -- 显示器配置
      hl.monitor({
        output = "",
        mode = "preferred",
        position = "auto",
        scale = 1.5,
      })

      -- 主修饰键
      local mod = "SUPER"

      -- 打开终端
      hl.bind(mod .. " + Return", hl.dsp.exec_cmd("foot"))

      -- 关闭窗口
      hl.bind(mod .. " + Q", hl.dsp.window.close())

      -- 退出 Hyprland
      hl.bind(mod .. " + SHIFT + E", hl.dsp.exit())
    '';
  };

  programs.foot.enable = true;
}
