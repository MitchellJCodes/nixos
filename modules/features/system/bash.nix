{...}: {
  flake.modules.nixos.bash = {pkgs, ...}: {
    programs.bash.enable = true;
    environment.shells = with pkgs; [bashInteractive];
  };
}
