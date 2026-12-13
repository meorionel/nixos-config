{ pkgs, inputs, ... }:

{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";

    fcitx5 = {
      addons = with pkgs; [
        fcitx5-gtk
        qt6Packages.fcitx5-chinese-addons
        fcitx5-pinyin-zhwiki
      ];
    };
  };

  # 安装 Mellow 主题
  home.file = {
    ".local/share/fcitx5/themes/mellow-sakura-dark".source =
      "${inputs.mellow-themes}/mellow/mellow-sakura-dark";

    ".local/share/fcitx5/themes/mellow-sakura".source =
      "${inputs.mellow-themes}/mellow/mellow-sakura";
  };

  # 设置 Fcitx5 Classic UI 主题
  i18n.inputMethod.fcitx5.settings.addons.classicui.globalSection = {
    Theme = "mellow-sakura-dark";
  };
}