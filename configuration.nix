{ config, pkgs, lib, username, ... }:
{
  imports = [
    ./hardware-configuration.nix
  ];

  # Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_6_12;
  boot.kernelModules = [ "k10temp" "coretemp" ];

  # Hostname & networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.scanRandMacAddress = true;
  networking.networkmanager.wifi.macAddress = "random";
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ 80 443 ];
  networking.firewall.allowedUDPPorts = [ 53 67 68 ];  
  
  # DNS over HTTPS via Quad9
services.resolved = {
  enable = true;
  dnssec = "allow-downgrade";
  dnsovertls = "opportunistic";
  extraConfig = ''
    DNS=9.9.9.9#dns.quad9.net 149.112.112.112#dns.quad9.net
    FallbackDNS=9.9.9.9#dns.quad9.net
  '';
};
  # Kernel hardening
boot.kernel.sysctl = {
  "kernel.kptr_restrict" = 2;
  "kernel.dmesg_restrict" = 1;
  "kernel.sysrq" = 0;
  "fs.protected_hardlinks" = 1;
  "fs.protected_symlinks" = 1;
  "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
  "net.ipv4.conf.all.rp_filter" = 1;
  "net.ipv4.conf.all.accept_source_route" = 0;
  "net.ipv4.conf.all.send_redirects" = 0;
  "kernel.core_pattern" = "|/bin/false";
  "kernel.yama.ptrace_scope" = 1;
  "net.ipv4.tcp_syncookies" = 1;
  "net.ipv4.tcp_syn_retries" = 2;
  "net.ipv4.tcp_synack_retries" = 2;
  "net.ipv4.tcp_max_syn_backlog" = 4096;
}; 

# Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Timezone & locale
  time.timeZone = "Africa/Brazzaville";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.keyMap = "sg";

  # Hyprland
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;
  programs.hyprland.xwayland.enable = true;

  # X server (needed for XWayland + NVIDIA)
  services.xserver.enable = true;

  # Display manager
  services.displayManager.defaultSession = "hyprland-uwsm";
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "astronaut-video";
    enableHidpi = true;
  };

  # Audio
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Users
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" ];
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;


  # Unfree packages
  nixpkgs.config.allowUnfree = true;

  # Swap
  swapDevices = [
    { device = "/swapfile"; size = 12288; }
  ];

  zramSwap = {
    enable = true;
    memoryPercent = 15;
    algorithm = "zstd";
  };

  # Service hardening
systemd.services.wpa_supplicant.serviceConfig = {
  PrivateTmp = true;
  ProtectHome = true;
  NoNewPrivileges = true;
  ProtectSystem = "strict";
};

systemd.services.systemd-timesyncd.serviceConfig = {
  PrivateTmp = true;
  ProtectHome = true;
  NoNewPrivileges = true;
};

# Nix store protection
nix.settings.allowed-users = [ "@wheel" "root" "ryu" ];
nix.settings.trusted-users = [ "root" ];

programs.steam.enable = true;
  system.stateVersion = "25.11";
}
