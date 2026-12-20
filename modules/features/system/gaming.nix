{...}: {
  flake.modules.nixos.gaming = {pkgs, ...}: {
    programs.gamemode.enable = true;

    programs.gamescope = {
      enable = true;
      enableWsi = true;
      capSysNice = false;
    };

    programs.steam = {
      enable = true;
      package = pkgs.steamWithMillennium;

      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
    };

    environment.systemPackages = with pkgs; [
      wineWow64Packages.stable
      winetricks
      protontricks
      protonplus
      lutris
      goverlay
      mangohud
    ];
  };
}
