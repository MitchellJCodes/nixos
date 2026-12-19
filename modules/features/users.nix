{...}: {
  flake.modules.nixos.users = {
    pkgs,
    username,
    ...
  }: {
    users.users.${username} = {
      isNormalUser = true;
      initialPassword = "temp";
      description = username;

      shell = pkgs.nushell;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
