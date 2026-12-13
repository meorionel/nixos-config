{ ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "meorionel";
        email = "cookie@meorion.moe";
      };

      init.defaultBranch = "main";
      core.editor = "nano";
    };
  };
}
