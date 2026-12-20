{...}: {
  flake.modules.nixos.services = {pkgs, ...}: {
    # Disable hibernation, but keep regular suspend/sleep
    systemd.sleep.settings.Sleep = {
      AllowSuspend = true;
      AllowHibernation = true;
      AllowHybridSleep = true;
      AllowSuspendThenHibernate = true;
    };

    # Hardware / power
    hardware.bluetooth.enable = true;
    hardware.i2c.enable = true;
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;

    # Automatically switch power profiles based on AC/battery state
    services.udev.extraRules = ''
      # AC connected: balanced
      ACTION=="change", SUBSYSTEM=="power_supply", ATTR{type}=="Mains", ENV{POWER_SUPPLY_ONLINE}=="1", RUN+="${pkgs.power-profiles-daemon}/bin/powerprofilesctl set balanced"

      # AC disconnected: power saver
      ACTION=="change", SUBSYSTEM=="power_supply", ATTR{type}=="Mains", ENV{POWER_SUPPLY_ONLINE}=="0", RUN+="${pkgs.power-profiles-daemon}/bin/powerprofilesctl set power-saver"
    '';

    # Printing
    services.printing = {
      enable = true;
      webInterface = true;
    };

    # File system handling
    services.gvfs.enable = true;
    services.udisks2.enable = true;

    # Security
    services.gnome.gnome-keyring.enable = true;
    security = {
      polkit.enable = true;
      pam.services = {
        login.enableGnomeKeyring = true;
        greetd.enableGnomeKeyring = true;
      };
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

    # X11 keyboard configuration
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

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
