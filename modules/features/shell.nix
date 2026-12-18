{...}: {
  flake.modules.nixos.shell = {
    pkgs,
    username,
    ...
  }: {
    users.users.${username}.shell = pkgs.nushell;
  };
}
