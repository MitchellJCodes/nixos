{...}: {
  flake.modules.nixos.bash = {pkgs, ...}: {
    environment.shells = with pkgs; [bashInteractive];
  };
}
