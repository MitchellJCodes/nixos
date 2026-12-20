{...}: {
  flake.modules.homeManager.ghostty = {pgks, ...}: {
    programs.ghostty = {
      enable = true;

      settings = {
        background-opacity = 0.8;

        window-padding-x = 10;
        window-padding-y = 10;

        font-family = "AdwaitaMono Nerd Font Mono";
        font-size = 13;

        confirm-close-surface = false;
        quit-after-last-window-closed = false;

        cursor-style = "block";
        shell-integration-features = "no-cursor";

        theme = "noctalia";
      };
    };
  };
}
