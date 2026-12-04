{...}: {
  flake.modules.nixos.users = {username, ...}: {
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
