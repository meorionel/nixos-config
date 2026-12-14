
{ inputs, pkgs, config, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;

  caelestiaShell =
    inputs.caelestia-shell.packages.${system}.with-cli.overrideAttrs (old: {
      nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
        pkgs.python3
      ];

      postInstall = (old.postInstall or "") + ''
        SHELL_DIR="$out/share/caelestia-shell"

        python3 - "$SHELL_DIR" <<'PY'
        import pathlib
        import re
        import sys

        root = pathlib.Path(sys.argv[1])

        # --------------------------------------------------
        # 1. WindowSettings.qml
        # 禁止 Caelestia 主动修改 Hyprland 窗口圆角
        # --------------------------------------------------

        window_file = root / "services/WindowSettings.qml"
        text = window_file.read_text()

        pattern = re.compile(
            r'Hypr\.extras\.applyOptions\(\s*'
            r'\{\s*'
            r'"decoration:rounding"\s*:\s*root\.rounding\s*'
            r'\}\s*'
            r'\);'
        )

        text, count = pattern.subn(
            "// Window rounding is managed by Home Manager.",
            text
        )

        if count != 1:
            raise SystemExit(
                f"WindowSettings.qml: expected 1 replacement, got {count}"
            )

        window_file.write_text(text)

        # --------------------------------------------------
        # 2. BatteryMonitor.qml
        # 禁止电源策略修改 Hyprland 窗口圆角
        # 保留动画、模糊、阴影等其他电源策略
        # --------------------------------------------------

        battery_file = root / "daemons/BatteryMonitor.qml"
        text = battery_file.read_text()

        pattern = re.compile(
            r'if\s*\(\s*settings\.disableRounding\s*===\s*"disable"\s*\)'
            r'\s*options\["decoration:rounding"\]\s*=\s*0\s*;'
            r'\s*else\s+if\s*\(\s*settings\.disableRounding\s*===\s*"enable"\s*\)'
            r'\s*options\["decoration:rounding"\]\s*=\s*WindowSettings\.rounding\s*;'
        )

        text, count = pattern.subn(
            "// Window rounding is managed by Home Manager.",
            text
        )

        if count != 1:
            raise SystemExit(
                f"BatteryMonitor.qml: expected 1 replacement, got {count}"
            )

        battery_file.write_text(text)

        print("Caelestia patches applied successfully.")
        PY
      '';
    });

in
{
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
  ];

  programs.caelestia = {
    enable = true;
    systemd.enable = false;
    cli.enable = true;

    package = caelestiaShell;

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

  xdg.configFile."caelestia/shell.json".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos-config/home/meorion/caelestia/shell.json";
}
