{...}: {
  flake.modules.homeManager.bash = {...}: {
    programs.bash = {
      enable = true;

      shellAliases = {
        cat = "bat";
        ff = "fastfetch";
        neofetch = "fastfetch";
        helix = "hx";
        lg = "lazygit";
        nix-list = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
        nix-gc = "sudo nix-collect-garbage -d";
      };
    };

    programs.starship = {
      enable = true;
      enableBashIntegration = true;
      presets = [
        "nerd-font-symbols"
      ];
    };

    programs.atuin = {
      enable = true;
      enableBashIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableBashIntegration = true;
    };

    programs.carapace = {
      enable = true;
      enableBashIntegration = true;
    };
  };
}
