{pkgs, ...}: {
  flake.modules.nixos.users = {username, ...}: {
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
