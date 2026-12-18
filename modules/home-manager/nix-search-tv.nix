{...}: {
  flake.modules.homeManager.nix-search-tv = {pkgs, ...}: {
    programs.nix-search-tv = {
      enable = true;

      settings = {
        indexes = [
          "nixpkgs"
          "home-manager"
          "nixos"
          "nur"
          "noogle"
        ];

        update_interval = "168h";
      };
    };

    home.packages = [
      (pkgs.writeShellApplication {
        name = "ns";

        runtimeInputs = with pkgs; [
          fzf
          nix-search-tv
        ];

        text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
      })
    ];
  };
}
