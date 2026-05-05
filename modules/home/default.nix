{ username, ... }:
{
  imports = [
    ./zsh.nix
    ./packages.nix
    ./waybar.nix
    ./hyprland.nix
    ./cursor.nix
    ./mangohud.nix
    ./mako.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

  home.file.".config/alacritty/alacritty.toml".source = ../../config/alacritty/alacritty.toml;
  home.file.".config/rofi/config.rasi".source = ../../config/rofi/nyancat.rasi;
  home.file.".config/wlogout/layout".source = ../../config/wlogout/layout;
  home.file.".config/wlogout/style.css".source = ../../config/wlogout/style.css;
  home.file.".config/wlogout/background.png".source = ../../config/wlogout/background.png;

  programs.nixvim.enable = true;
}
