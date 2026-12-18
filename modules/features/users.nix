{...}: {
  flake.modules.nixos.users = {
    pkgs,
    username,
    ...
  }: {
    users.users.${username} = {
      enable = true;
      package = pkgs.nushell;
    };

    users.users.${username} = {
      isNormalUser = true;
      initialPassword = "temp";
      description = username;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
