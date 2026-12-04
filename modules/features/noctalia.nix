{...}: {
  flake.modules.nixos.noctalia = {pkgs, ...}: {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      recommendedServices.enable = true;
    };

    environment.systemPackages = [
      (pkgs.python3.withPackages (ps:
        with ps; [
          pip
          virtualenv
          numpy
          onnxruntime
          pillow
        ]))
    ];
  };

  flake.modules.homeManager.noctalia = {...}: {
    xdg.configFile."noctalia/noctalia-config.toml".source =
      ../../home-files/.config/noctalia/noctalia-config.toml;
  };
}
