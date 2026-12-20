{inputs, ...}: {
  flake.modules.homeManager.luciole = {...}: {
    imports = [
      inputs.luciole.homeModules.default
    ];

    programs.luciole = {
      enable = true;

      settings = {
        browser = {
          always_show_tab_bar = false;
          chooser_view_mode = "grid";
          show_hidden = false;
          show_new_folder_button = false;
          show_preview = false;
          show_sidebar = true;
          show_sidebar_button = false;
          view_mode = "grid";
        };
      };
    };
  };
}
