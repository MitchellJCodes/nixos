{...}: {
  flake.modules.nixos.virt-manager = {
    config,
    pkgs,
    ...
  }: {
    # Virtualizaton
    virtualisation.libvirtd = {
      enable = true;

      qemu = {
        package = pkgs.qemu_kvm;

        # TPM support (Windows 11, etc.)
        swtpm.enable = true;

        # Enable secure boot firmware
        runAsRoot = false;
      };
    };

    # Nixvm
    virtualisation.vmVariant = {
      virtualisation = {
        memorySize = 4096;
        cores = 4;
        graphics = true;

        qemu.options = [
          "-device virtio-vga-gl"
          "-display gtk,gl=on"
        ];
      };
    };

    # Virt-manager GUI
    programs.virt-manager.enable = true;

    # SPICE USB redirection
    virtualisation.spiceUSBRedirection.enable = true;

    # Packages
    environment.systemPackages = with pkgs; [
      virt-manager
      virt-viewer
      qemu
      qemu_kvm
      swtpm
      spice
      spice-gtk
      spice-protocol
      dnsmasq
      libguestfs
      guestfs-tools
      virtiofsd
    ];

    # USB support
    services.udev.packages = [
      pkgs.libvirt
    ];

    # Useful if you want graphical guests
    services.spice-vdagentd.enable = true;
  };
}
