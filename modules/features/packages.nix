{ ... }:
{
  flake.modules.nixos.packages =
    {
      config,
      pkgs,
      ...
    }:

    {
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
        nix-search-tv

        # Formatters
        prettier
        alejandra
        ruff
        rustfmt
        stylua
        gofumpt
        shfmt
        taplo
        clang-tools

        # lsps
        nil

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
        rhythmbox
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
        comaps
        seahorse
        btrfs-assistant
        bazaar

        # Office
        kdePackages.okular
        libreoffice
        hunspell
        hunspellDicts.en_US
        hyphenDicts.en_US
      ];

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
