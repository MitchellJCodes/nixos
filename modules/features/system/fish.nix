{...}: {
  flake.modules.nixos.fish = {pkgs, ...}: {
    programs.fish.enable = true;
  };
}
