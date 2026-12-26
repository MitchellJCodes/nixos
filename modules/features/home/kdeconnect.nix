{...}: {
  flake.modules.homeManager.kdeconnect = {...}: {
    programs.kdeconnect.enable = true;
  };
}
