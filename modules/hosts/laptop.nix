{
  config,
  inputs,
  ...
}: let
  username = "mitch";
in {
  flake.nixosConfigurations.laptop = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    specialArgs = {
      inherit inputs username;
    };

    modules = [
      inputs.home-manager.nixosModules.default

      config.flake.modules.nixos."boot"
      config.flake.modules.nixos."networking"
      config.flake.modules.nixos."audio"
      config.flake.modules.nixos."greeter"
      config.flake.modules.nixos."users"
      config.flake.modules.nixos."bash"
      config.flake.modules.nixos."nushell"
      config.flake.modules.nixos."cardwired"
      config.flake.modules.nixos."umbriel"
      config.flake.modules.nixos."android-connect"
      config.flake.modules.nixos."desktop-defaults"
      config.flake.modules.nixos."fonts"
      config.flake.modules.nixos."gaming"
      config.flake.modules.nixos."retro-gaming"
      config.flake.modules.nixos."packages"
      config.flake.modules.nixos."thunderbird"
      config.flake.modules.nixos."virt-manager"
      config.flake.modules.nixos."howdy"
      config.flake.modules.nixos."services"
      config.flake.modules.nixos."nvidia-laptop"
      config.flake.modules.nixos."laptop-swap"

      ./../../hardware/laptop/hardware-configuration.nix

      # Home Manager is part of the NixOS generation; no separate switch is needed.
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "hm-bak";

          users.mitch.imports = [
            config.flake.modules.homeManager.dotfiles
            config.flake.modules.homeManager.bash
            config.flake.modules.homeManager.nushell
            config.flake.modules.homeManager.direnv
            config.flake.modules.homeManager.umbriel
            config.flake.modules.homeManager.noctalia
            config.flake.modules.homeManager.luciole
            config.flake.modules.homeManager.wallpapers
            config.flake.modules.homeManager.cursor
            config.flake.modules.homeManager.gtk
            config.flake.modules.homeManager.qt
            config.flake.modules.homeManager.ghostty
            config.flake.modules.homeManager.direnv
            config.flake.modules.homeManager.btop
            config.flake.modules.homeManager.helix
            config.flake.modules.homeManager.yazi
            config.flake.modules.homeManager.zellij
            config.flake.modules.homeManager.librewolf
            config.flake.modules.homeManager.fastfetch

            # Applications
            config.flake.modules.homeManager.nix-search-tv
          ];
        };
      }

      {
        system.stateVersion = "26.05";
        nixpkgs.hostPlatform = "x86_64-linux";
      }
    ];
  };
}
