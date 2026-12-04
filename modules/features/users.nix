{...}: {
  flake.modules.nixos.users = {username, ...}: {
    users.users.${username} = {
      isNormalUser = true;
      description = username;

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };
    virtualisation.vmVariant.users.users.${username}.initialPassword = "test";
  };
}
