{...}: {
  flake.modules.homeManager.nushell = {pkgs, ...}: {
    programs.nushell = {
      enable = true;
      loadSessionVariables = true;

      configFile.source =
        ../../home-files/.config/nushell/config.nu;

      envFile.source =
        ../../home-files/.config/nushell/env.nu;
    };

    programs.starship = {
      enable = true;
      enableNushellIntegration = true;
      presets = [
        "nerd-font-symbols"
      ];
    };

    programs.atuin = {
      enable = true;
      enableNushellIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableNushellIntegration = true;
    };

    programs.nix-your-shell = {
      enable = true;
      enableNushellIntegration = true;
    };

    # Completions
    programs.fish.enable = true;
    programs.carapace.enable = true;
  };
}
