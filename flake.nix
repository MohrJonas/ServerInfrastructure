{
  description = "Flake for my personal server infrastructure";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    comin = {
      url = "github:nlewo/comin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    server-secrets = {
      url = "git+ssh://git@github.com/mohrjonas/serversecrets?shallow=1";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      nixosConfigurations = builtins.mapAttrs (
        name: _:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = inputs;
          modules = [
            ./modules/config-updater.nix
            ./hosts/${name}/configuration.nix
          ];
        }
      ) (builtins.readDir ./hosts);
    };
}
