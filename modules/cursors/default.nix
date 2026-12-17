{ config, lib, pkgs, ... }:

let
  meguminCursor = pkgs.runCommand "megumin-cursor" { } ''
    mkdir -p "$out/share/icons"
    cp -r ${./MeguminCursor} "$out/share/icons/MeguminCursor"
  '';
in
{
  home.pointerCursor = {
    name = "MeguminCursor";
    package = meguminCursor;
    size = 32;

    gtk.enable = true;
    x11.enable = true;
  };
}
