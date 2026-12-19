{...}: {
  flake.modules.homeManager.dotfiles = {lib, ...}: {
    home.username = lib.mkDefault "mitch";
    home.homeDirectory = lib.mkDefault "/home/mitch";
    home.stateVersion = lib.mkDefault "26.05";
    xdg.enable = true;

    xdg.configFile = {
      "alacritty/alacritty.toml".source = ../../home-files/.config/alacritty/alacritty.toml;
      "btop/btop.conf".source = ../../home-files/.config/btop/btop.conf;
      "fastfetch/config.jsonc".source = ../../home-files/.config/fastfetch/config.jsonc;
      "foot/foot.ini".source = ../../home-files/.config/foot/foot.ini;
      "helix/config.toml".source = ../../home-files/.config/helix/config.toml;
      "helix/languages.toml".source = ../../home-files/.config/helix/languages.toml;
      "yazi/keymap.toml".source = ../../home-files/.config/yazi/keymap.toml;
      "yazi/theme.toml".source = ../../home-files/.config/yazi/theme.toml;
      "yazi/yazi.toml".source = ../../home-files/.config/yazi/yazi.toml;
      "zed/settings.json".source = ../../home-files/.config/zed/settings.json;
      "zellij/config.kdl".source = ../../home-files/.config/zellij/config.kdl;
    };
  };
}
