{...}: {
  den.aspects.tldr.homeManager = {...}: {
    programs.tealdeer = {
      enable = true;
      settings.updates.auto_update = true;
    };
  };
}
