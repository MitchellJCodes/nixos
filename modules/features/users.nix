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

      shell = pkgs.fish;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
