{...}: {
  flake.modules.nixos.fish = {pkgs, ...}: {
    environment.shells = with pkgs; [fish];
  };
}
