{
  description = "NixOS configuration for mbp";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/6fcc160353f63555b560f25588925133c8f61f2a";
    nixpkgs-claude-code.url = "github:NixOS/nixpkgs/5ee9f0ecf9ea4ef788544118d184a5d37baf5eee";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-claude-code, home-manager, ... }:
    let
      system = "x86_64-linux";
      pkgs-claude-code = import nixpkgs-claude-code {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations.mbp = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit pkgs-claude-code; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
        ];
      };
    };
}
