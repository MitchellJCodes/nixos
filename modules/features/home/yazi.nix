{...}: {
  flake.modules.homeManager.yazi = {pkgs, ...}: {
    programs.yazi = {
      enable = true;

      settings = {
        opener = {
          edit = [
            {
              run = "hx %s";
              block = true;
              for = "unix";
            }
          ];

          play = [
            {
              run = "mpv %s";
              orphan = true;
              for = "unix";
            }
          ];

          open = [
            {
              run = "xdg-open %s1";
              desc = "Open";
            }
          ];
        };

        open.prepend_rules = [
          {
            mime = "text/*";
            use = "edit";
          }
        ];
      };

      theme = {
        flavor = {
          dark = "noctalia";
          light = "noctalia";
        };
      };

      keymap = {
        mgr.prepend_keymap = [
          {
            on = "!";
            run = ''shell "$SHELL" --block'';
            desc = "Open default shell here";
          }
        ];
      };
    };
  };
}
