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
    millennium
  ];

  users = {
    mitch = {
      description = "Mitch";
      hashedPassword = "$y$j9T$gA1VLMyVjLTBg/mObqTTL/$3UtVQ/pFc637EPNRehTRxrHGPLIGPbmV.zKrM0O0VvA";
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
            backupFileExtension = "backup";
          };
          xdg = {
            enable = true;
            userDirs = {
              enable = true;
              createDirectories = true;
            };
          };
        })
        users;
    };
  };
}
