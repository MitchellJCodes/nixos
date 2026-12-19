{...}: {
  flake.modules.homeManager.nix-search-tv = {pkgs, ...}: {
    programs.nix-search-tv = {
      enable = true;
      enableTelevisionIntegration = true;
      home.packages = with pkgs; [
        television
      ];
    };
  };
}
