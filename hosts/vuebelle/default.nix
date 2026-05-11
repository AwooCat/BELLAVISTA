{ hostname, config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];
  networking.hostName = hostname;
  sops.age.keyFile = "/home/ryu/.config/sops/age/keys.txt";
  # local.mullvad.enable = true; # uncomment when Mullvad subscription arrives
  boot.kernelModules = [ "acpi_call" ];
  boot.extraModulePackages = [ config.boot.kernelPackages.acpi_call ];
  # Sync Fn+Q power mode with powerprofilesctl
  services.acpid = {
    enable = true;
    handlers.fnq-power-mode = {
      event = "wmi PNP0C14:01 000000d5 00000000";
      action = ''
        MODE=$(echo '\_SB_.GZFD.WMAA 0 0x2C 0' > /proc/acpi/call && tr -d '\0' < /proc/acpi/call)
        case $MODE in
          0x0) ${pkgs.power-profiles-daemon}/bin/powerprofilesctl set balanced ;;
          0x1) ${pkgs.power-profiles-daemon}/bin/powerprofilesctl set performance ;;
          0x2) ${pkgs.power-profiles-daemon}/bin/powerprofilesctl set power-saver ;;
        esac
      '';
    };
  };
}
