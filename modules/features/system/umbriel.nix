{...}: {
  flake.modules.nixos.umbriel = {...}: {
    programs.umbriel.enable = true;

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    xdg.portal = {
      enable = true;
      config.common.default = [
        "umbriel"
        "*"
      ];
    };
  };
}
