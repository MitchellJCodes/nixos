{...}: {
  flake.modules.homeManager.git = {...}: {
    programs.git.enable = true;
    programs.lazygit = {
      enable = true;
      method = "never";
      settings.update.days = 0;
    };
  };
}
