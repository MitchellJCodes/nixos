{...}: {
  flake.modules.nixos.users = {username, ...}: {
    users.defaultUserShell = {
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
