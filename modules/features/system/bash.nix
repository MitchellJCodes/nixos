{...}: {
  den.aspects.bash.nixos = {pkgs, ...}: {
    environment.shells = with pkgs; [bashInteractive];
  };
}
