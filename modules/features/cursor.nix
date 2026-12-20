{...}: {
  flake.modules.homeManager.cursor = {pkgs, ...}: {
    home.pointerCursor = {
      enable = true;
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
      x11.enable = true;
      gtk.enable = true;
    };
  };
}
