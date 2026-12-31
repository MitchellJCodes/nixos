{...}: {
  den.aspects.git.homeManager = {...}: {
    programs.git.enable = true;
    programs.lazygit = {
      enable = true;
      settings.update = {
        days = 0;
        method = "never";
      };
    };
  };
}
