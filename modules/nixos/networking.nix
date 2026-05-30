{ lib, ... }:
{
  # Standalone iwd
  networking.wireless.iwd.enable = true;
  networking.wireless.iwd.settings.General.EnableNetworkConfiguration = true;
  networking.wireless.iwd.settings.General.AddressRandomization = "network";
  networking.wireless.iwd.settings.Settings.AutoConnect = true;
  networking.networkmanager.enable = false;
  networking.wireless.enable = lib.mkForce false;
  # Firewall
  networking.firewall.enable = true;
  networking.firewall.allowedUDPPorts = [ 53 67 68 ];
  # DNS over TLS via Quad9
  # Domains=~. forces resolved to use Quad9 globally,
  # overriding per-link DNS pushed by iwd's DHCP
  services.resolved = {
  enable = true;
  settings = {
    Resolve = {
      DNS = "9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net";
      FallbackDNS = "9.9.9.9#dns.quad9.net";
      Domains = "~.";
      DNSOverTLS = "true";
      DNSSEC = "allow-downgrade";
    };
  };
};
}
