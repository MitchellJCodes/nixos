{...}: {
  flake.modules.homeManager.dotfiles = {lib, ...}: {
    home.username = lib.mkDefault "mitch";
    home.homeDirectory = lib.mkDefault "/home/mitch";
    home.stateVersion = lib.mkDefault "26.05";
    xdg.enable = true;

    xdg.configFile = {
      "Thunar/uca.xml".source = ../../home-files/.config/Thunar/uca.xml;
      "alacritty/alacritty.toml".source = ../../home-files/.config/alacritty/alacritty.toml;
      "btop/btop.conf".source = ../../home-files/.config/btop/btop.conf;
      "fastfetch/config.jsonc".source = ../../home-files/.config/fastfetch/config.jsonc;
      "foot/foot.ini".source = ../../home-files/.config/foot/foot.ini;
      "helix/config.toml".source = ../../home-files/.config/helix/config.toml;
      "helix/languages.toml".source = ../../home-files/.config/helix/languages.toml;
      "umbriel/cfg/animation.toml".source = ../../home-files/.config/umbriel/cfg/animation.toml;
      "umbriel/cfg/autostart.toml".source = ../../home-files/.config/umbriel/cfg/autostart.toml;
      "umbriel/cfg/display.toml".source = ../../home-files/.config/umbriel/cfg/display.toml;
      "umbriel/cfg/input.toml".source = ../../home-files/.config/umbriel/cfg/input.toml;
      "umbriel/cfg/keybinds.toml".source = ../../home-files/.config/umbriel/cfg/keybinds.toml;
      "umbriel/cfg/layout.toml".source = ../../home-files/.config/umbriel/cfg/layout.toml;
      "umbriel/cfg/misc.toml".source = ../../home-files/.config/umbriel/cfg/misc.toml;
      "umbriel/cfg/rules.toml".source = ../../home-files/.config/umbriel/cfg/rules.toml;
      "umbriel/config.toml".source = ../../home-files/.config/umbriel/config.toml;
      "xfce4/xfconf/xfce-perchannel-xml/thunar.xml".source =
        ../../home-files/.config/xfce4/xfconf/xfce-perchannel-xml/thunar.xml;
      "yazi/keymap.toml".source = ../../home-files/.config/yazi/keymap.toml;
      "yazi/theme.toml".source = ../../home-files/.config/yazi/theme.toml;
      "yazi/yazi.toml".source = ../../home-files/.config/yazi/yazi.toml;
      "zed/settings.json".source = ../../home-files/.config/zed/settings.json;
      "zellij/config.kdl".source = ../../home-files/.config/zellij/config.kdl;
    };
  };
}
