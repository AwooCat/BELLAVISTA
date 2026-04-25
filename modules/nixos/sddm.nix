{ pkgs, sddmThemePackage, ... }:
{
  # Display manager
  services.displayManager.defaultSession = "hyprland-uwsm";
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "astronaut-video";
    enableHidpi = true;
    extraPackages = [
      sddmThemePackage
      pkgs.qt6.qtmultimedia
      pkgs.qt6.qtvirtualkeyboard
      pkgs.qt6.qtsvg
    ];
  };

  environment.systemPackages = [ sddmThemePackage ];
}
