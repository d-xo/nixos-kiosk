{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.kiosk = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; flake = self; };
      modules = [
        ./src/kiosk.nix
        ({...}: {
          isoImage.squashfsCompression = "lz4";
          services.qemuGuest.enable = true;
        })
      ];
    };
  };
}
