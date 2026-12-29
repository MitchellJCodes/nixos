{...}: {
  flake.modules.nixos.networking-amd = {...}: {
    networking = {
      hostName = "amd-nixos-btw";

      networkmanager = {
        enable = true;
        dns = "systemd-resolved";
        wifi.backend = "iwd";
      };

      wireless.iwd.enable = true;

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

    # Enable NetworkManager wait-online at boot
    systemd.services.NetworkManager-wait-online.enable = true;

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
