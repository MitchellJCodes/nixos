{lib, ...}: {
  den.aspects.primary-user.nixos = {
    options.my.primaryUser = lib.mkOption {
      type = lib.types.str;
      default = "mitch";
      description = "The primary interactive system user.";
    };
  };
}
