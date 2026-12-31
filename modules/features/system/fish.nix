{...}: {
  den.aspects.fish.nixos = {pkgs, ...}: {
    environment.shells = with pkgs; [fish];
  };
}
