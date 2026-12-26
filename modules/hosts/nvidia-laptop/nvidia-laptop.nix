{
  config,
  inputs,
  ...
}: {
  flake.nixosConfigurations.nvidia-laptop-nixos-btw = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = {inherit inputs;};

    modules = [
      inputs.home-manager.nixosModules.default

      config.flake.modules.nixos."boot"
      config.flake.modules.nixos."networking-nvidia-laptop"
      config.flake.modules.nixos."audio"
      config.flake.modules.nixos."graphics"
      config.flake.modules.nixos."greeter"
      config.flake.modules.nixos."umbriel"
      config.flake.modules.nixos."users"
      config.flake.modules.nixos."bash"
      config.flake.modules.nixos."nushell"
      config.flake.modules.nixos."cardwired"
      config.flake.modules.nixos."android-connect"
      config.flake.modules.nixos."fonts"
      config.flake.modules.nixos."gaming"
      config.flake.modules.nixos."retro-gaming"
      config.flake.modules.nixos."packages"
      config.flake.modules.nixos."virt-manager"
      config.flake.modules.nixos."howdy"
      config.flake.modules.nixos."services"
      config.flake.modules.nixos."laptop-swap"
      config.flake.modules.nixos."laptop-nvidia"
      config.flake.modules.nixos."gpu-screen-recorder"
      config.flake.modules.nixos."kdeconnect"

      ./_hardware-configuration.nix
      {
        system.stateVersion = "26.05";
        nixpkgs.hostPlatform = "x86_64-linux";
      }
    ];
  };
}
