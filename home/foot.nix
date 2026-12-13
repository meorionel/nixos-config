{ pkgs, ... }:

{
  programs.foot = {
    enable = true;

    settings = {
      main = {
      	font = "monospace:size=8";
	      dpi-aware = "no";
	      pad = "12x12";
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
        background = "1e1e2e";
        foreground = "cdd6f4";
      };
    };
  };
}
