{...}: {
  flake.modules.homeManager.fish = {...}: {
    programs.fish = {
      enable = true;

      shellAliases = {
        ls = "eza --icons --color=never";
        ll = "eza -l --icons --color=never";
        la = "eza -la --icons --color=never";

        yeet = "paru -Rns";
        ".." = "cd ..";
        ff = "fastfetch";
        helix = "hx";

        nix-list = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
        nix-gc = "sudo nix-collect-garbage -d";
      };

      interactiveShellInit = ''
        set -gx EDITOR helix
        set -g fish_greeting
      '';
    };

    programs.starship = {
      enable = true;
      enableFishIntegration = true;
    };

    programs.atuin = {
      enable = true;
      enableFishIntegration = true;
    };

    programs.zoxide = {
      enable = true;
      enableFishIntegration = true;
      options = ["--cmd cd"];
    };

    programs.nix-your-shell = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
