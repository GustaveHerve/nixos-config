{
  description = "Personal NixOS configuration flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
    let
      system = "x86_64-linux";

      mkHost = hostname: nixpkgs.lib.nixosSystem {
      inherit system;

      modules = [
        ./hosts/${hostname}

	home-manager.nixosModules.default

        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs; };

            users.gustave = import ./home/home.nix;
          };
        }
      ];
    };
    in {
      nixosConfigurations = {
        main-desktop = mkHost "main-desktop";
        legion-laptop = mkHost "legion-laptop";
      };
  };
}
