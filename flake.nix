{
  description = "My flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = {self, nixpkgs, ...}: {
    nixosConfigurations = {
      waffle = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [./hosts/waffle/configuration.nix];
      };
      geting = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [./hosts/geting/configuration.nix];
      };
    };
  };
}

