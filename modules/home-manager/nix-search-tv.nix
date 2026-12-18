{...}: {
  flake.modules.homeManager.nix-search-tv = {
    programs.nix-search-tv = {
      enable = true;
      enableTelevisionIntegration = true;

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
  };
}
