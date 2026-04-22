{ pkgs, unstable, self, system, ... }:
{
  environment.systemPackages = with pkgs; [
    hyprland hyprpaper
    librewolf firefox
    steam lutris bolt-launcher
    fastfetch kdePackages.okular
    lm_sensors wine winetricks
    signal-desktop simplex-chat-desktop
    lolcat pcmanfm gvfs udisks2 usbimager
    pkgs.qt6.qtbase pkgs.qt6.qtsvg
    pkgs.qt6.qtmultimedia pkgs.qt6.qtvirtualkeyboard pkgs.qt6.qtwayland
    self.packages.${system}.sddmAstronautVideo
  ] ++ (with unstable; [
    heroic
  ]);
  services.displayManager.sddm.extraPackages = with pkgs; [
    self.packages.${system}.sddmAstronautVideo
    pkgs.qt6.qtmultimedia
    pkgs.qt6.qtvirtualkeyboard
    pkgs.qt6.qtsvg
  ];
}
