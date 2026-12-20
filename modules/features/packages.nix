{...}: {
  flake.modules.nixos.packages = {
    config,
    pkgs,
    ...
  }: {
    # General Packages
    environment.systemPackages = with pkgs; [
      # CLI
      wl-clipboard
      file
      fastfetch
      pywalfox-native
      git
      ripgrep
      ffmpeg
      _7zz
      jq
      poppler
      fd
      fzf
      bat
      tldr
      sl

      # File systems
      btrfs-progs
      e2fsprogs
      xfsprogs
      f2fs-tools
      exfatprogs
      ntfs3g
      dosfstools

      # GUI Applications
      mpv
      jellyfin-desktop
      snapshot
      quodlibet
      qalculate-gtk
      imv
      gnome-disk-utility
      audacity
      signal-desktop
      xarchiver
      localsend
      system-config-printer
      komikku
      gearlever
      seahorse
      btrfs-assistant

      # Office
      libreoffice
      hunspell
      hunspellDicts.en_US
      hyphen
      hyphenDicts.en_US
    ];

    programs.lazygit.enable = true;

    # OBS-Studio
    programs.obs-studio = {
      enable = true;

      plugins = with pkgs.obs-studio-plugins; [
        wlrobs
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-gstreamer
        obs-vkcapture
      ];
    };

    # GSR-UI
    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true; # For overlay
    };
  };
}
