{...}: {
  flake.modules.homeManager.bash = {...}: {
    programs.bash = {
      enable = true;
    };

    programs.starship = {
      enable = true;
      enableBashIntegration = true;
    };

    programs.atuin = {
      enable = true;
      enableBashIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableBashIntegration = true;
    };
  };
}
