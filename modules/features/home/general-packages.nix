{...}: {
  flake.modules.homeManager.general-packages = {
    config,
    pkgs,
    ...
  }: {
    home.packages = with pkgs; [
      wl-clipboard
      file
      ffmpeg
      _7zz
      fd
      tldr
      sl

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
    ];
  };
}
