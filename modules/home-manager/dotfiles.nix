{...}: {
  flake.modules.homeManager.dotfiles = {lib, ...}: {
    home.username = lib.mkDefault "mitch";
    home.homeDirectory = lib.mkDefault "/home/mitch";
    home.stateVersion = lib.mkDefault "26.05";
    xdg.enable = true;

    xdg.configFile = {
      "fastfetch/config.jsonc".source = ../../home-files/.config/fastfetch/config.jsonc;
      "zed/settings.json".source = ../../home-files/.config/zed/settings.json;
      "zellij/config.kdl".source = ../../home-files/.config/zellij/config.kdl;
    };
  };
}
