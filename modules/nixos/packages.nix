{ pkgs, unstable, ... }:
{
  environment.systemPackages = with pkgs; [
    librewolf firefox 
    lutris bolt-launcher nix-index
    fastfetch kdePackages.okular hydra-check
    lm_sensors wine winetricks briar-desktop 
    signal-desktop simplex-chat-desktop
    lolcat pcmanfm gvfs udisks2 usbimager
    qt6.qtbase qt6.qtsvg
    qt6.qtmultimedia qt6.qtvirtualkeyboard qt6.qtwayland
    unstable.heroic
  ];
}
