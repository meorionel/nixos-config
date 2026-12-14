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
      os-check = "sudo nixos-rebuild dry-build --flake /etc/nixos#seirA";
    };

    initContent = ''
      if [[ -r "$HOME/.local/state/caelestia/sequences.txt" ]]; then
        /run/current-system/sw/bin/cat \
          "$HOME/.local/state/caelestia/sequences.txt"
      fi
    '';
  };

  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;

    settings = builtins.fromJSON (
      builtins.readFile ./oh-my-posh.json
    );
  };

  home.sessionPath = [
    "$HOME/.bun/bin"
  ];
}
