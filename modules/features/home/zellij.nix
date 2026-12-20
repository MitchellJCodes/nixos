{...}: {
  flake.modules.homeManager.zellij = {...}: {
    programs.zellij = {
      enable = true;

      settings = {
        theme = "noctalia";

        default_shell = "nu";

        show_startup_tips = false;
        show_release_tips = false;

        pane_frames = false;

        terminal = {
          font = "AdwaitaMono Nerd Font Mono";
          font_size = 13;
          opacity = 0.8;
          padding = 10;
          cursor_style = "block";
        };
      };
    };
  };
}
