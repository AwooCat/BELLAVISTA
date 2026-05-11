# modules/nixos/mullvad.nix
# Mullvad VPN — enable via local.mullvad.enable = true
{ lib, config, pkgs, ... }:
let
  cfg = config.local.mullvad;
in
{
  options.local.mullvad.enable = lib.mkEnableOption "Mullvad VPN";
  config = lib.mkIf cfg.enable {
    services.mullvad-vpn = {
      enable = true;
      package = pkgs.mullvad-vpn;
    };
  };
}
