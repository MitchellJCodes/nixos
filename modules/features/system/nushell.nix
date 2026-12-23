{...}: {
  flake.modules.nixos.nushell = {pkgs, ...}: {
    programs.nushell.enable = true;
    environment.shells = with pkgs; [nushell];
  };
}
