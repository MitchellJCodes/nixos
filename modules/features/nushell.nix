{...}: {
  flake.modules.nixos.nushell = {
    pkgs,
    username,
    ...
  }: {
    users.users.${username}.shell = pkgs.nushell;
    environment.shells = [pkgs.nushell];
    environment.systemPackages = [pkgs.nushell];
  };

  flake.modules.homeManager.nushell = {...}: {
    xdg.configFile = {
      "nushell/atuin.nu".source = ../../home-files/.config/nushell/atuin.nu;
      "nushell/config.nu".source = ../../home-files/.config/nushell/config.nu;
      "nushell/env.nu".source = ../../home-files/.config/nushell/env.nu;
      "nushell/starship.nu".source = ../../home-files/.config/nushell/starship.nu;
      "nushell/zoxide.nu".source = ../../home-files/.config/nushell/zoxide.nu;
    };
  };
}
