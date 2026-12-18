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

    programs.bash = {
      enable = true;

      initExtra = ''
        if [[ $- == *i* ]]; then
          exec nu
        fi
      '';
    };

    programs.starship = {
      enable = true;
      enableNushellIntegration = true;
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
    # programs.fish.enable = true;
    programs.carapace.enable = true;
  };
}
