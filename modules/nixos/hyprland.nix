{ ... }:
{
  # Hyprland
  programs.hyprland.enable = true;
  programs.hyprland.withUWSM = true;
  programs.hyprland.xwayland.enable = true;

  # X server (needed for XWayland + NVIDIA)
  services.xserver.enable = true;
}
