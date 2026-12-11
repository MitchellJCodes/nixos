{...}: {
  flake.modules.nixos.laptop-networking = {...}: {
    networking = {
      hostName = "nixos-laptop";

      networkmanager = {
        enable = true;
        dns = "systemd-resolved";
      };

      firewall = {
        enable = true;

        # LocalSend
        allowedTCPPorts = [53317];
        allowedUDPPorts = [53317];
      };
    };

    # Disable NetworkManager wait-online at boot
    systemd.services.NetworkManager-wait-online.enable = false;

    # Network service discovery / mDNS
    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = false;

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
          "9.9.9.9#dns.quad9.net"
          "149.112.112.112#dns.quad9.net"
          "2620:fe::fe#dns.quad9.net"
          "2620:fe::9#dns.quad9.net"
        ];

        DNSOverTLS = "yes";
        DNSSEC = "yes";
        Domains = ["~."];
      };
    };
  };
}
