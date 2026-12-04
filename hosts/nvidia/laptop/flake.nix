{
  description = "My Nixos Nvidia Laptop Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    millennium = {
      url = "github:SteamClientHomebrew/Millennium?dir=packages/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole.url = "github:noctalia-dev/luciole/cachix";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      millennium,
      ...
    }:
    let
      username = "mitch";
    in
    {
      nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit
            inputs
            username
            ;
        };

        modules = [
          {
            nixpkgs.overlays = [
              millennium.overlays.default
            ];
          }
          ./configuration.nix
        ];
      };
    };
}
