{config, ...}: let
  inherit (config.flake.modules) homeManager;

  users = {
    mitch = {
      description = "Mitch";
      hashedPassword = "$y$j9T$c2qdOdAuIagLV7/Li4a6l0$cbeFwvgVl4wBI0mmTiZYsvwFDteeku021WW.c7K8w72";

      shell = "nushell";

      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd"
        "kvm"
        "adbusers"
        "video"
      ];

      home = {
        stateVersion = "26.05";

        modules = with homeManager; [
          nushell
          bash
          umbriel
          noctalia
          luciole
          wallpapers
          cursor
          gtk
          qt
          ghostty
          direnv
          btop
          helix
          yazi
          zellij
          librewolf
          fastfetch
          desktop-defaults
          nix-search-tv
        ];
      };
    };
  };
in {
  flake.modules.nixos.users = {
    lib,
    pkgs,
    ...
  }: {
    # Primary user
    options.my.primaryUser = lib.mkOption {
      type = lib.types.str;
      default = "mitch";
      description = "The primary interactive system user.";
    };

    config = {
      # NixOS user accounts
      users.users =
        lib.mapAttrs (name: user: {
          isNormalUser = true;
          description = user.description;
          hashedPassword = user.hashedPassword;
          shell = pkgs.${user.shell};
          extraGroups = user.extraGroups;
        })
        users;

      # Home Manager user configurations
      home-manager.users =
        lib.mapAttrs (name: user: {
          imports = user.home.modules;

          home = {
            username = name;
            homeDirectory = "/home/${name}";
            stateVersion = user.home.stateVersion;
          };
          xdg.enable = true;
        })
        users;
    };
  };
}
