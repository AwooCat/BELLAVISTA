# modules/nixos/wireguard.nix
# Proton VPN WireGuard — connect with: sudo wg-quick up protonvpn
{ config, lib, ... }:
{
  sops.secrets.wireguard_private_key = {
    sopsFile = ../../secrets/protonvpn.yaml;
  };
  networking.firewall.checkReversePath = "loose";
  systemd.services.wg-quick-protonvpn.wantedBy = lib.mkForce [];
  networking.wg-quick.interfaces.protonvpn = {
    address = [ "10.2.0.2/32" "2a07:b944::2:2/128" ];
    dns = [ "10.2.0.1" "2a07:b944::2:1" ];
    privateKeyFile = config.sops.secrets.wireguard_private_key.path;
    peers = [
      {
        publicKey = "7fu30seb7WT0ViYGe/tkjNzqgJZM3hPa0QF0g/SXnQM=";
        allowedIPs = [ "0.0.0.0/0" "::/0" ];
        endpoint = "95.173.205.163:51820";
        persistentKeepalive = 25;
      }
    ];
  };
}
