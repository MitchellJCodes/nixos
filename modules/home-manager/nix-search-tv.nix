{...}: {
  flake.modules.homeManager.nix-search-tv = {
    programs = {
      television = {
        enable = true;
        enableNushellIntegration = true;
      };

      nix-search-tv = {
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
  };
}
