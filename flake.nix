{
  description = "Configuration of Meorion for seirA sign and Nixos";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      url = "git+https://github.com/cykler01/cykler-caelestia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    qtengine = {
      url = "git+https://github.com/kossLAN/qtengine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mellow-themes = {
      url = "git+https://github.com/sanweiya/fcitx5-mellow-themes";
      flake = false;
    };

    hyprfm = {
      url = "git+https://github.com/soyeb-jim285/hyprfm";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    file-box.url = "git+https://github.com/meorionel/file-box";
  };

  outputs = inputs@{ nixpkgs, home-manager, qtengine, hyprfm, file-box, ... }: {
    nixosConfigurations.seirA = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix

        qtengine.nixosModules.default

        home-manager.nixosModules.home-manager

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;

            extraSpecialArgs = { inherit inputs; };

            users.meorion = import ./home/default.nix;
          };
        }
      ];
    };
  };
}
