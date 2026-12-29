{...}: {
  flake.modules.homeManager.foot = {...}: {
    programs.foot = {
      enable = true;

      settings = {
        main = {
          font = "AdwaitaMono Nerd Font Mono:size=13";
          pad = "10x10";
          include = "~/.config/foot/themes/noctalia";
        };

        colors-dark = {
          alpha = 0.8;
        };

        colors-light = {
          alpha = 0.8;
        };
      };
    };
  };
}
