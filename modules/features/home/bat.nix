{...}: {
  flake.modules.homeManager.bat = {...}: {
    programs.bat = {
      enable = true;
      config = {
        theme = "noctalia";
      };
    };
    home.shellAliases = {
      cat = "bat --paging=never";
    };
  };
}
