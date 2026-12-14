{ pkgs, ... }:

{
  programs.foot = {
    enable = true;

    settings = {
      main = {
        font = "monospace:size=14";
        dpi-aware = "no";
        pad = "10x10";
        term = "xterm-256color";
        initial-color-theme = "dark";
      };

      cursor = {
        style = "beam";
        blink = "yes";
      };

      scrollback = {
        lines = 10000;
      };

      mouse = {
        hide-when-typing = "yes";
      };

      colors-dark = {
        alpha = 0.75;
      };
    };
  };
}