{ ... }:

{
  fileSystems."/home/mitch/Storage" = {
    device = "/dev/disk/by-uuid/84c14256-1335-4ad1-8063-248dd8493164";
    fsType = "btrfs";

    options = [
      "nofail"
      "noatime"
      "x-gvfs-show"
    ];
  };
}
