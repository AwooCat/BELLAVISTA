{ pkgs, lib, ... }:
{
  # Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nix.gc = {
    automatic = true;
    dates = "monthly";
    options = "--delete-older-than 30d";
  };
  nix.optimise.automatic = true;
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelModules = [
    "k10temp"    # AMD CPU temps
    "coretemp"   # Intel CPU temps — harmless on AMD, needed on Intel
  ];
  # Bluetooth
  hardware.bluetooth.enable = true;
  hardware.enableAllFirmware = true;
  services.blueman.enable = true;
  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 5;
    extraArgs = [
      "--prefer" "^(electron|firefox|chrome)$"
      "--avoid" "^(alacritty|hyprland)$"
    ];
  };
 
  # Timezone & locale
  time.timeZone = "Africa/Brazzaville";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "sg";
}
