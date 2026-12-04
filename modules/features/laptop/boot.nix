{ ... }:
{
  flake.modules.nixos.laptop-boot =
    { pkgs, ... }:

    {
      boot = {
        # Filesystems
        supportedFilesystems = {
          btrfs = true;
          ext4 = true;
          xfs = true;
          f2fs = true;
          exfat = true;
          ntfs = true;
          vfat = true;
          cifs = true;
        };

        plymouth = {
          enable = true;
          theme = "spinner";
        };

        consoleLogLevel = 3;

        kernelParams = [
          "quiet"
          "rd.udev.log_level=3"
          "rd.systemd.show_status=auto"
        ];

        # kernelPackages = pkgs.linuxPackages_latest;

        loader = {
          efi.canTouchEfiVariables = true;

          timeout = 0;

          systemd-boot.enable = true;
        };
      };
    };
}
