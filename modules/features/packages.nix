{...}: {
  flake.modules.nixos.packages = {
    config,
    pkgs,
    ...
  }: {
    # General Packages
    environment.systemPackages = with pkgs; [
      # CLI
      tree-sitter
      wl-clipboard
      eza
      btop
      yazi
      file
      fastfetch
      pywalfox-native
      git
      helix
      ripgrep
      ffmpeg
      _7zz
      jq
      poppler
      fd
      fzf
      resvg
      imagemagick
      xdg-user-dirs
      glib
      bat
      tldr
      ddcutil
      sl

      # AndroidConnect
      android-tools
      scrcpy
      psmisc
      qrencode
      sshfs

      # Formatters & lsp's
      prettier
      alejandra
      ruff
      pyright
      rustfmt
      rust-analyzer
      stylua
      gofumpt
      gopls
      shfmt
      taplo
      clang-tools
      nil
      marksman
      ltex-ls-plus

      # File systems
      btrfs-progs
      e2fsprogs
      xfsprogs
      f2fs-tools
      exfatprogs
      ntfs3g
      dosfstools

      # Terminal
      # foot
      ghostty

      # Theme
      bibata-cursors
      papirus-icon-theme
      adw-gtk3
      nwg-look
      kdePackages.qt6ct
      mpvpaper

      # Shell
      starship
      zoxide
      atuin
      zellij

      # Applications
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
      luciole

      # Office
      libreoffice
      hunspell
      hunspellDicts.en_US
      hyphen
      hyphenDicts.en_US
    ];

    programs.nix-search-tv = {
      enable = true;
      enableTelevisionIntegration = true;
      settings = {
        indexes = [
          "nixpkgs"
          "home-manager"
          "nixos"
          "nur"
          "noogle"
        ];
        update_interval = "168h";
      };
    };

    programs.direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    programs.neovim = {
      enable = true;
      viAlias = true;
      vimAlias = true;
    };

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
