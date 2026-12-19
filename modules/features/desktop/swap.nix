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
      "/dev/disk/by-uuid/aeb66706-4135-411c-a87e-0e0d6ddc231a";

    boot.kernelParams = [
      "resume_offset=346662144"
    ];
  };
}
