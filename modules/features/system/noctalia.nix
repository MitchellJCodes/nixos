{...}: {
  flake.modules.nixos.noctalia = {...}: {
    programs.noctalia = {
      enable = true;
      # systemd.enable = true;
    };
  };
}
