{...}: {
  flake.modules.nixos.desktop-swap = {...}: {
    zramSwap = {
      enable = true;
      memoryPercent = 50;
      algorithm = "zstd";
    };

    swapDevices = [
      {
        device = "/var/lib/swapfile";
        size = 32 * 1024;
      }
    ];
    boot.resumeDevice =
      "/dev/disk/by-uuid/64d1bcf1-ddb4-4f39-bd65-01cbbfb97f91";

    boot.kernelParams = [
      "resume_offset=13923677"
    ];
  };
}
