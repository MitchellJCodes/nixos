{...}: {
  flake.modules.nixos.fish = {pkgs, ...}: {
    programs.fish.enable = true;
  };

  flake.modules.homeManager.fish = {...}: {
    programs.fish = {
      enable = true;

      shellAliases = {
        ls = "eza --icons=auto";
        ll = "eza -l --icons=auto";
        la = "eza -la --icons=auto";
        lg = "lazygit";
        ".." = "cd ..";
        ff = "fastfetch";
        helix = "hx";
        neofetch = "fastfetch";
        nix-list = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
        nix-gc = "sudo nix-collect-garbage -d";
      };

      interactiveShellInit = ''
        set -g fish_greeting
      '';
    };

    programs.starship = {
      enable = true;
      enableFishIntegration = true;
      presets = [
        "nerd-font-symbols"
      ];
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

    programs.carapace = {
      enable = true;
      enableFishIntegration = true;
    };
    home.sessionVariables = {
      EDITOR = "hx";
      VISUAL = "hx";
    };
  };
}
