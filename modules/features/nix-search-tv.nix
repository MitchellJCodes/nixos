{...}: {
  flake.modules.homeManager.nix-search-tv = {pkgs, ...}: {
    programs.nix-search-tv = {
      enable = true;
      enableTelevisionIntegration = true;
    };

    programs.television.enable = true;

    home.shellAliases.ns = "tv nix-search-tv";
  };
}
