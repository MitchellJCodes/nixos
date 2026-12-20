{...}: {
  flake.modules.nixos.desktop = {
    config,
    pkgs,
    ...
  }: {
    # Desktop authentication / connectivity
    users.users.mitch.extraGroups = [
      "adbusers"
      "video"
    ];

    # V4L2 loopback for AndroidConnect / scrcpy
    boot.extraModulePackages = with config.boot.kernelPackages; [
      v4l2loopback
    ];

    boot.extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=10 card_label="scrcpy-panel" exclusive_caps=0
    '';
  };
}
