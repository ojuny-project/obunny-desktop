{
  description = "Obunny Desktop - simple kids desktop session (mangoWM + waybar)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-icons = {
      url = "github:duxlabs-dev/dux-icons";
      flake = false;
    };

    wvkbd = {
      url = "github:ojuny-project/wvkbd";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      flake-parts,
      nixpkgs,
      ...
    }:
    let
      inherit (nixpkgs) lib;
      inherit (lib.fileset) toList fileFilter;

      isNixModule = file: file.hasExt "nix" && file.name != "flake.nix" && !lib.hasPrefix "_" file.name;

      importTree = path: toList (fileFilter isNixModule path);
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = importTree ./modules ++ [
        inputs.flake-parts.flakeModules.modules
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      flake = {
        nixosModules.default = self.modules.nixos.obunny-desktop;
        nixosModules.obunny-desktop = self.modules.nixos.obunny-desktop;
        nixosModules.obunny-desktop-base = self.modules.nixos.obunny-desktop-base;
        nixosModules.obunny-desktop-options = self.modules.nixos.obunny-desktop-options;
      };
    };
}
