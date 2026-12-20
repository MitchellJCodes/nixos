{...}: {
  flake.modules.homeManager.gtk = {pkgs, ...}: {
    gtk = {
      enable = true;

      theme = {
        name = "adw-gtk3";
        package = pkgs.adw-gtk3;
      };

      font = {
        name = "Adwaita Sans";
        size = 11;
      };

      iconTheme = {
        package = pkgs.papirus-icon-theme;
        name = "Papirus-Dark";
      };
    };
  };
}
