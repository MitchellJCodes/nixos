{...}: {
  flake.modules.nixos.nushell = {pkgs, ...}: {
    environment.shells = with pkgs; [nushell];
  };
}
