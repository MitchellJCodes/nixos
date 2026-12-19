{...}: {
  flake.modules.homeManager.gtk = {pkgs, ...}: {
    gtk = {
      enable = true;

      font = {
        name = "Adwaita Sans";
        size = 11;
      };

      iconTheme = {
        package = pkgs.papirus-icon-theme;
        name = "Papirus-Dark";
      };

      cursorTheme = {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
        size = 24;
      };
    };
  };
}
