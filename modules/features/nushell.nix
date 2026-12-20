{...}: {
  flake.modules.nixos.nushell = {pkgs, ...}: {
    environment.shells = [
      pkgs.nushell
    ];
  };
  flake.modules.homeManager.nushell = {pkgs, ...}: {
    programs.nushell = {
      enable = true;
      loadSessionVariables = true;

      environmentVariables = {
        EDITOR = "hx";
        VISUAL = "hx";
      };

      settings = {
        show_banner = false;
      };

      shellAliases = {
        ff = "fastfetch";
        neofetch = "fastfetch";
        helix = "hx";
        lg = "lazygit";
        nix-list = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";
        nix-gc = "sudo nix-collect-garbage -d";
      };

      extraConfig = ''
        # Alt+S: Toggle sudo
        $env.config.keybindings ++= [{
            name: toggle_sudo
            modifier: alt
            keycode: char_s
            mode: [emacs vi_insert vi_normal]
            event: {
                send: executehostcommand
                cmd: "let cmd = (commandline); commandline edit (if $cmd starts-with 'sudo ' { $cmd | str substring 5.. } else { 'sudo ' ++ $cmd });"
            }
        }]
      '';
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

    programs.carapace = {
      enable = true;
      enableNushellIntegration = true;
    };
  };
}
