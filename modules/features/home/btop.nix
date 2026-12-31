{...}: {
  den.aspects.btop.homeManager = {pkgs, ...}: {
    programs.btop = {
      enable = true;

      settings = {
        color_theme = "noctalia";
        theme_background = false;
        truecolor = true;
      };
    };
  };
}
