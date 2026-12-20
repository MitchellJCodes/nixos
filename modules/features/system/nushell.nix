{...}: {
  flake.modules.nixos.nushell = {pkgs, ...}: {
    programs.nushell.enable = true;
  };
}
