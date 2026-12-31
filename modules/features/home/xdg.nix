{...}: {
  den.aspects.xdg.homeManager = {...}: {
    xdg = {
      enable = true;
      userDirs = {
        enable = true;
        createDirectories = true;
      };
    };
  };
}
