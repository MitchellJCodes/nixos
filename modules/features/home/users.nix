{den, ...}: {
  den.aspects.mitch = {
    includes = [
      den.batteries.define-user

      den.aspects.general-packages
      den.aspects.nushell
      den.aspects.bash
      den.aspects.xdg
      den.aspects.umbriel
      den.aspects.noctalia
      den.aspects.luciole
      den.aspects.wallpapers
      den.aspects.cursor
      den.aspects.gtk
      den.aspects.qt
      den.aspects.foot
      den.aspects.direnv
      den.aspects.btop
      den.aspects.helix
      den.aspects.yazi
      den.aspects.zellij
      den.aspects.librewolf
      den.aspects.thunderbird
      den.aspects.fastfetch
      den.aspects.desktop-defaults
      den.aspects.nix-search-tv
      den.aspects.millennium
      den.aspects.obs-studio
      den.aspects.git
      den.aspects.libreoffice
      den.aspects.mpv
      den.aspects.ripgrep
      den.aspects.fzf
      den.aspects.bat
      den.aspects.tldr
      den.aspects.fd
    ];

    user = {pkgs, ...}: {
      isNormalUser = true;
      description = "Mitch";
      hashedPassword = "$y$j9T$gA1VLMyVjLTBg/mObqTTL/$3UtVQ/pFc637EPNRehTRxrHGPLIGPbmV.zKrM0O0VvA";
      shell = pkgs.nushell;
      extraGroups = [
        "networkmanager"
        "wheel"
        "libvirtd"
        "kvm"
        "adbusers"
        "video"
      ];
    };

    homeManager = {
      home.stateVersion = "26.05";
      home.backupFileExtension = "backup";
    };
  };
}
