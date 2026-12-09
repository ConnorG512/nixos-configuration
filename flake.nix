{
  description = "Nix operating system configuration flake.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs?ref=nixos-26.11"; 
    nvf.url = "github:notashelf/nvf";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nff.url = "github:ConnorG512/nff";
    msc.url = "github:ConnorG512/msc";
  };

  outputs =
    inputs@{ self
    , nixpkgs
    , nixpkgs-stable
    , nvf
    , home-manager
    , nff
    , msc
    , ...
    }:
    let
      system = "x86_64-linux";
      pkgsUnfree = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
      
      pkgsStableUnfree = import nixpkgs-stable {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in
    {
      formatter.${system} = pkgsUnfree.nixpkgs-fmt;

      nixosConfigurations = {
        desktop = nixpkgs.lib.nixosSystem {
          pkgs = pkgsUnfree;
          modules = [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
            }
            nff.nixosModules.fastfetch
            nvf.nixosModules.default
            "${self}/hosts/desktop/configuration.nix"
          ];
          specialArgs = {
            inherit self inputs pkgsStableUnfree;
          };
        };

        laptop = nixpkgs.lib.nixosSystem {
          pkgs = pkgsUnfree;
          modules = [
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
            }
            nvf.nixosModules.default
            nff.nixosModules.fastfetch
            "${self}/hosts/laptop/configuration.nix"
          ];
          specialArgs = {
            inherit self;
          };
        };
      };
    };
}
