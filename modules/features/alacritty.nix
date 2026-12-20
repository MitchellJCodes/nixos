{...}: {
  flake.modules.homeManager.alacritty = {...}: {
    programs.alacritty = {
      enable = false;

      settings = {
        window = {
          opacity = 0.8;

          padding = {
            x = 10;
            y = 10;
          };
        };

        font = {
          normal = {
            family = "Adwaita mono";
          };

          size = 13.0;
        };

        general = {
          import = [
            "~/.config/alacritty/themes/noctalia.toml"
          ];
        };
      };
    };
  };
}
