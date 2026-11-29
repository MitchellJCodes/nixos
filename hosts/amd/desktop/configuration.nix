{ config, pkgs, ... }:

{
  imports = [
    # Shared modules
    ../../../shared/system/audio.nix
    ../../../shared/system/greeter.nix
    ../../../shared/system/swap.nix
    ../../../shared/system/users.nix
    # ../../../shared/system/users-fish.nix

    # ../../../shared/hardware/nvidia.nix
    # ../../../shared/hardware/nvidia-laptop.nix
    # ../../../shared/hardware/rog.nix
    ../../../shared/hardware/cardwired.nix

    ../../../shared/desktop/defaults.nix
    ../../../shared/desktop/desktop.nix
    ../../../shared/desktop/fonts.nix
    ../../../shared/desktop/lucoile.nix

    # ../../../shared/programs/browsers/firefox.nix
    ../../../shared/programs/browsers/librewolf.nix

    ../../../shared/programs/gaming.nix
    ../../../shared/programs/packages.nix
    ../../../shared/programs/thunderbird.nix
    ../../../shared/programs/virt-manager.nix

    ../../../shared/services/howdy.nix
    ../../../shared/services/services.nix

    ../../../shared/dotfiles/dotfiles.nix

    # Host specific
    ./modules/system/networking.nix
    ./modules/system/boot.nix
    # ./modules/system/storage.nix
    ./hardware-configuration.nix
  ];

  system.stateVersion = "26.05";
}
