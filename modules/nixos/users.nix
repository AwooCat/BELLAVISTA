{ pkgs, username, ... }:
{
  # Users
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" "wheel" "video" "gamemode" ];    
    shell = pkgs.zsh;
  };

  # Zsh
  programs.zsh.enable = true;

  # Steam
  programs.steam.enable = true;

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

  system.stateVersion = "25.11";
}
