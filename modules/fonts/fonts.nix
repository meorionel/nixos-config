{ pkgs, ... }:

let
  allo = pkgs.runCommand "allo-font" {} ''
    mkdir -p $out/share/fonts/truetype
    cp ${./allo/AlloVariable.ttf} $out/share/fonts/truetype/
  '';

  lxgw975 = pkgs.runCommand "lxgw-975-yuan" {} ''
    mkdir -p $out/share/fonts/truetype

    cp ${./lxgw/LXGW975YuanSC-400W.ttf} $out/share/fonts/truetype/
    cp ${./lxgw/LXGW975YuanSC-500W.ttf} $out/share/fonts/truetype/
    cp ${./lxgw/LXGW975YuanSC-700W.ttf} $out/share/fonts/truetype/
  '';
in
{
  fonts = {
    packages = with pkgs; [
      maple-mono.NF-CN
      allo
      lxgw975
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts-color-emoji
    ];

    fontconfig = {
      enable = true;

      defaultFonts = {
        sansSerif = [
          "Allo Variable"
          "LXGW 975 Yuan SC"
          "Noto Sans CJK SC"
        ];

        serif = [
          "Noto Serif CJK SC"
        ];

        monospace = [
          "Maple Mono NF CN"
        ];

        emoji = [
          "Noto Color Emoji"
        ];
      };
    };
  };
}
