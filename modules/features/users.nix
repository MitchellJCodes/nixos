{...}: {
  flake.modules.nixos.users = {username, ...}: {
    users.users.${username} = {
      isNormalUser = true;
      initialPassword = "test";
      description = username;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
