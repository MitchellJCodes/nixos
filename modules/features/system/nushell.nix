{...}: {
  den.aspects.nushell.nixos = {pkgs, ...}: {
    environment.shells = with pkgs; [nushell];
  };
}
