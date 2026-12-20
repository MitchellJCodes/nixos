{...}: {
  flake.modules.homeManager.qt = {pkgs, ...}: {
    qt = {
      enable = true;

      platformTheme.name = "qtct";

      platformTheme.package = with pkgs; [
        qt6Packages.qt6ct
      ];

      qt6ctSettings = {
        Appearance = {
          style = "Fusion";
          icon_theme = "Papirus-Dark";
        };
      };
    };
  };
}
