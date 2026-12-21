{config, ...}: let
  inherit (config.flake.modules) homeManager;

  sharedHomeModules = with homeManager; [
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
    thunderbird
    fastfetch
    desktop-defaults
    nix-search-tv
  ];

  users = {
    default-user = {
      description = "Default User";
      hashedPassword = "$y$j9T$76Fnps9bEeqDL.6iu70ek0$XO4YDqrTZ4t4tOxYnqLrGB5N3Pgl97XgxAQ8Ctbow8A";
      shell = "nushell";

      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd"
        "kvm"
        "adbusers"
        "video"
      ];

      home.stateVersion = "26.05";
      home.modules = sharedHomeModules;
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
      default = "default-user";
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
            backupFileExtension = "backup";
          };
          xdg.enable = true;
        })
        users;
    };
  };
}
