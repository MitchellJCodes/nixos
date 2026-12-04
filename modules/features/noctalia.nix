{ ... }:
{
  flake.modules.nixos.noctalia = { ... }: {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      recommendedServices.enable = true;
    };
  };

  flake.modules.homeManager.noctalia = { ... }: {
    xdg.configFile."noctalia/noctalia-config.toml".source =
      ../../home-files/.config/noctalia/noctalia-config.toml;
  };
}
