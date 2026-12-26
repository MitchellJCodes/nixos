{...}: {
  flake.modules.homeManager.gpu-screen-recorder = {...}: {
    programs.gpu-screen-recorder = {
      enable = true;
      ui.enable = true;
    };
  };
}
