{ inputs, ... }:

{
  imports = [
    inputs.file-box.homeManagerModules.default
  ];

  programs.file-box = {
    enable = true;
    autostart = true;
    autostartMethod = "systemd";
  };
}