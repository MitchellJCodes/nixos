{...}: {
  flake.modules.nixos.users = {username, ...}: {
    users.users.${username} = {
      isNormalUser = true;
      initalPassword = "test";
      description = username;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
  };
}
