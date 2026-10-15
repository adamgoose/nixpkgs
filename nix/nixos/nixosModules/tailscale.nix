{unstable, ...}: {
  # Enable Tailscale
  services.tailscale = {
    enable = true;
    package = unstable.tailscale;
    serve.services.teslamate.endpoints = {
      "tcp:443" = "http://127.0.0.1:4000";
    };
    serve.services.teslamate-grafana.endpoints = {
      "tcp:443" = "http://127.0.0.1:3000";
    };
  };

  # Configure DNS
  networking.nameservers = ["100.100.100.100" "8.8.8.8" "1.1.1.1"];
  networking.search = ["bearded-ordinal.ts.net"];

  # Configure Firewall
  networking.firewall = {
    checkReversePath = "loose";
    interfaces.tailscale0 = {
      allowedTCPPortRanges = [
        {
          from = 1;
          to = 65535;
        }
      ];
      allowedUDPPortRanges = [
        {
          from = 1;
          to = 65535;
        }
      ];
    };
  };
}
