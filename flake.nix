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
      mkHost = { hostname, system }: nixpkgs.lib.nixosSystem {
        inherit system;

        modules = [
          ./hosts/${hostname}
          home-manager.nixosModules.default

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;

              extraSpecialArgs = {
                inherit inputs hostname;
              };

              users.gustave = import ./home/home.nix;
            };
          }
        ];
      };
    in {
      nixosConfigurations = {
        main-desktop = mkHost {
          hostname = "main-desktop";
          system = "x86_64-linux";
        };

        legion-laptop = mkHost {
          hostname = "legion-laptop";
          system = "x86_64-linux";
        };
      };
    };
}
