{...}: {
  den.aspects.bat.homeManager = {...}: {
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
