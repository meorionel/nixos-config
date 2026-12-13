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

      -- 全屏
      hl.bind(mod .. " + F",
        hl.dsp.window.fullscreen({
          mode = "fullscreen",
          action = "toggle"
        })
      )

      -- 应用启动器
      hl.bind(mod .. " + D",
        hl.dsp.global("caelestia:launcher")
      )

      -- 工作区切换与窗口移动
      for i = 1, 10 do
        local key = i % 10

        -- 切换工作区
        hl.bind(mod .. " + " .. key,
          hl.dsp.focus({ workspace = i })
        )

        -- 移动窗口到指定工作区
        hl.bind(mod .. " + SHIFT + " .. key,
          hl.dsp.window.move({ workspace = i })
        )

        -- 移动窗口但不切换工作区
        hl.bind(mod .. " + CTRL + " .. key,
          hl.dsp.window.move({
            workspace = i,
            follow = false
          })
        )
      end

      -- 窗口焦点切换与移动
      for _, direction in ipairs({
        "left", "right", "up", "down"
      }) do
        hl.bind(mod .. " + " .. direction,
          hl.dsp.focus({ direction = direction })
        )

        hl.bind(mod .. " + SHIFT + " .. direction,
          hl.dsp.window.move({ direction = direction })
        )
      endRaiseVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
        { locked = true, repeating = true }
      )

      -- 减小音量
      hl.bind("XF86AudioLowerVolume",
        hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
        { locked = true, repeating = true }
      )

      -- 扬声器静音
      hl.bind("XF86AudioMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
        { locked = true }
      )

      -- 麦克风静音
      hl.bind("XF86AudioMicMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
        { locked = true }
      )

      -- 增加亮度
      hl.bind("XF86MonBrightnessUp",
        hl.dsp.exec_cmd("brightnessctl set 5%+"),
        { locked = true, repeating = true }
      )

      -- 降低亮度
      hl.bind("XF86MonBrightnessDown",
        hl.dsp.exec_cmd("brightnessctl set 5%-"),
        { locked = true, repeating = true }
      )

      -- 滚轮切换工作区
      hl.bind(mod .. " + mouse_down",
        hl.dsp.focus({ workspace = "e+1" })
      )

      hl.bind(mod .. " + mouse_up",
        hl.dsp.focus({ workspace = "e-1" })
      )

      -- 鼠标拖动窗口
      hl.bind(mod .. " + mouse:272",
        hl.dsp.window.drag(),
        { mouse = true }
      )

      -- 鼠标调整窗口大小
      hl.bind(mod .. " + mouse:273",
        hl.dsp.window.resize(),
        { mouse = true }
      )

      -- 增大音量
      hl.bind("XF86AudioRaiseVolume",
        hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
        { locked = true, repeating = true }
      )

      -- 减小音量
      hl.bind("XF86AudioLowerVolume",
        hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
        { locked = true, repeating = true }
      )

      -- 扬声器静音
      hl.bind("XF86AudioMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
        { locked = true }
      )

      -- 麦克风静音
      hl.bind("XF86AudioMicMute",
        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
        { locked = true }
      )

      -- 增加亮度
      hl.bind("XF86MonBrightnessUp",
        hl.dsp.exec_cmd("brightnessctl set 5%+"),
        { locked = true, repeating = true }
      )

      -- 降低亮度
      hl.bind("XF86MonBrightnessDown",
        hl.dsp.exec_cmd("brightnessctl set 5%-"),
        { locked = true, repeating = true }
      )
    '';
  };

  programs.foot.enable = true;
}
