{...}: {
  flake.modules.nixos.umbriel = {...}: {
    programs.umbriel.enable = true;
  };
}
