{...}: {
  flake.modules.nixos.networking-nvidia-laptop = {...}: {
    networking = {
      hostName = "nvidia-laptop-nixos-btw";

      networkmanager = {
        enable = true;
        dns = "systemd-resolved";
      };

      firewall = {
        enable = true;

        allowedTCPPorts = [
          53317 # Localsend
        ];
        allowedUDPPorts = [
          53317 # Localsend
          5353 # mDNS discovery
        ];
      };
    };

    # Disable NetworkManager wait-online at boot
    systemd.services.NetworkManager-wait-online.enable = true;
    systemd.network.wait-online.enable = false;

    # Network service discovery / mDNS
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;

      settings = {
        publish = {
          "disable-publishing" = true;
          "publish-addresses" = false;
          "publish-workstation" = false;
        };
      };
    };

    # DNS
    services.resolved = {
      enable = true;

      settings.Resolve = {
        DNS = [
          "9.9.9.9"
          "149.112.112.112#dns.quad9.net"
          "2620:fe::fe#dns.quad9.net"
          "2620:fe::9#dns.quad9.net"
        ];

        DNSOverTLS = "true";
        DNSSEC = "allow-downgrade";
        Domains = ["~."];
      };
    };
  };
}
