{...}: {
  flake.modules.nixos.bash = {pkgs, ...}: {
    environment.shells = [
      pkgs.bashInteractive
    ];
  };
  flake.modules.homeManager.bash = {pkgs, ...}: {
    programs.bash = {
      enable = true;

      shellAliases = {
        ls = "eza --icons=auto";
        ll = "eza -l --icons=auto";
        la = "eza -la --icons=auto";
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

    home.packages = with pkgs; [
      eza
    ];

    home.sessionVariables = {
      EDITOR = "hx";
      VISUAL = "hx";
    };
  };
}
