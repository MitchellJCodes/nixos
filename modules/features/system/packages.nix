{...}: {
  flake.modules.nixos.packages = {
    config,
    pkgs,
    ...
  }: {
    environment.systemPackages = with pkgs; [
      wl-clipboard
      file
      fastfetch
      git
      ripgrep
      ffmpeg
      _7zz
      fd
      fzf
      bat
      tldr
      sl

      (python3.withPackages (ps:
        with ps; [
          numpy
          onnxruntime
          pillow
        ]))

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

      libreoffice
      hunspell
      hunspellDicts.en_US
      hyphen
      hyphenDicts.en_US
    ];
    programs.lazygit.enable = true;
    programs.kdeconnect.enable = true;
    programs.obs-studio = {
      enable = true;

      plugins = with pkgs.obs-studio-plugins; [
        obs-backgroundremoval
        obs-pipewire-audio-capture
        obs-gstreamer
        obs-vkcapture
      ];
    };
    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
  };
}
