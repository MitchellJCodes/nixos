{ ... }:
{
  flake.modules.nixos.services =
    { pkgs, ... }:

    {
      # Disable hibernation, but keep regular suspend/sleep
      systemd.sleep.settings.Sleep = {
        AllowSuspend = true;
        AllowHibernation = false;
        AllowHybridSleep = false;
        AllowSuspendThenHibernate = false;
      };

      # Printing
      services.printing = {
        enable = true;
        webInterface = true;
      };

      # File system handling
      services.gvfs.enable = true;
      services.udisks2.enable = true;

      # GNOME services used by desktop applications
      services.gnome.gnome-keyring.enable = true;
      programs.dconf.enable = true;

      # Flatpak
      services.flatpak.enable = true;

      systemd.services.flatpak-repo = {
        description = "Add Flathub Flatpak repository";

        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];
        wantedBy = [ "multi-user.target" ];

        path = [ pkgs.flatpak ];

        script = ''
          flatpak remote-add --if-not-exists \
            flathub https://dl.flathub.org/repo/flathub.flatpakrepo
        '';

        serviceConfig.Type = "oneshot";
      };

      # Force-install required Flatpaks
      systemd.services.flatpak-install = {
        description = "Install required Flatpak applications";

        after = [ "flatpak-repo.service" ];
        requires = [ "flatpak-repo.service" ];
        wantedBy = [ "multi-user.target" ];

        path = [ pkgs.flatpak ];

        script = ''
          flatpak install --system --noninteractive flathub \
            com.github.tchx84.Flatseal \
            com.usebottles.bottles
        '';

        serviceConfig.Type = "oneshot";
      };

      # AppImage
      programs.appimage = {
        enable = true;
        binfmt = true;
      };

      # Nix helper & settings
      programs.nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = "--keep-since 4d --keep 3";
        flake = "/home/mitch/Projects/nixos/";
      };
      nixpkgs.config.allowUnfree = true;
      nix.settings.auto-optimise-store = true;
      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Timezone and Locale
      time.timeZone = "America/New_York";

      i18n = {
        defaultLocale = "en_US.UTF-8";

        extraLocaleSettings = {
          LC_ADDRESS = "en_US.UTF-8";
          LC_IDENTIFICATION = "en_US.UTF-8";
          LC_MEASUREMENT = "en_US.UTF-8";
          LC_MONETARY = "en_US.UTF-8";
          LC_NAME = "en_US.UTF-8";
          LC_NUMERIC = "en_US.UTF-8";
          LC_PAPER = "en_US.UTF-8";
          LC_TELEPHONE = "en_US.UTF-8";
          LC_TIME = "en_US.UTF-8";
        };
      };
    };
}
