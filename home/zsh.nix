{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;

    autosuggestion = {
      enable = true;
      highlight = "fg=8";
      strategy = [
        "history"
        "completion"
      ];
    };

    syntaxHighlighting = {
      enable = true;

      highlighters = [
        "main"
        "brackets"
        "pattern"
      ];
    };

    shellAliases = {
      os-rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#seirA";
      os-check = "sudo nixos-rebuild dry-build --flake /etc/nixos#seitA";
    };
  };
}
