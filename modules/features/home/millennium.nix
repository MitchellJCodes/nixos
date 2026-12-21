{inputs, ...}: {
  flake.modules.homeManager.millennium = {pkgs, ...}: {
    imports = [
      inputs.nixos-millennium.homeManagerModules.default
    ];
    programs.steam.theme = pkgs.millenniumThemes.material-theme;

    programs.steam.millenniumConfig = {
      general = {
        checkForMillenniumUpdates = false;
        checkForPluginAndThemeUpdates = false;
        shouldShowThemePluginUpdateNotifications = false;
        onMillenniumUpdate = 0;
      };

      notifications = {
        showUpdateNotifications = false;
      };
      themes.conditions."material-theme-steam" = {
        "color" = "Matugen";
        "Font" = "Adwaita Sans";
        "Online Indicator" = "Alternative";

        "Toolbar Icon" = "Steam";
        "Toolbar Title" = "Default";
        "Toolbar Title Based on Icon" = "no";
        "Hide News Button" = "yes";
        "Hide Notifications Button" = "yes";
        "Hide Big Picture Mode Button" = "yes";
        "Hide Window Control Buttons" = "yes";
        "Hide URL Bar" = "yes";
        "Bottom Bar Style" = "Default";

        "Hide Left Sidebar" = "yes";
        "What's New" = "Compact";
        "Hide Add Shelf" = "yes";
        "Hide Activity Posting" = "yes";
        "Remove Shiny Effect" = "yes";
        "Game Card Hover Animation" = "Default";
        "Big Game Card Hover Animation" = "Default";

        "Profile VAC-Ban Visibility" = "Show";
        "Account Balance near Account Name" = "Blur";
      };
    };

    programs.steam.extensions = [
      {id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";} # ublock origin
    ];
  };
}
