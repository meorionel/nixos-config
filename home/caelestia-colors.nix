{ pkgs, ... }:

let
  caelestiaHyprlandColors = pkgs.writeShellApplication {
    name = "caelestia-hyprland-colors";

    runtimeInputs = [
      pkgs.jq
      pkgs.inotify-tools
      pkgs.hyprland
    ];

    text = ''
      SCHEME_DIR="$HOME/.local/state/caelestia"
      SCHEME="$SCHEME_DIR/scheme.json"

      apply_colors() {
        [ -f "$SCHEME" ] || return 0

        primary=$(jq -r '.colours.primary' "$SCHEME")
        inactive=$(jq -r '.colours.outline' "$SCHEME")

        hyprctl eval "hl.config({
          general = {
            col = {
              active_border = 'rgba($primary' .. 'ff)',
              inactive_border = 'rgba($inactive' .. '66)'
            }
          }
        })"
      }

      # 启动时应用当前主题
      apply_colors

      # 持续监听 Scheme 文件变化
      while IFS= read -r filename; do
        if [ "$filename" = "scheme.json" ]; then
          apply_colors
        fi
      done < <(
        inotifywait -m -q \
          -e close_write,moved_to,create \
          --format '%f' "$SCHEME_DIR"
      )
    '';
  };
in
{
  home.packages = [
    caelestiaHyprlandColors
  ];
}