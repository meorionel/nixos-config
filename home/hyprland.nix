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
        scale = 1,
      })

      hl.config({
        general = {
          gaps_in = 4,
          gaps_out = 8,
          border_size = 1,
          layout = "dwindle",
        },
      
        decoration = {
          rounding = 16,
          rounding_power = 2.0,
        },
      })

      hl.on("hyprland.start", function()
        hl.exec_cmd("caelestia shell -d")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd("wl-paste --type image --watch cliphist store")
      end)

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
