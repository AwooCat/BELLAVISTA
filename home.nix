{ config, pkgs, lib, username, ... }:
{
  imports = [
    ./home/zsh.nix
    ./home/packages.nix
    ./home/waybar.nix
    ./home/hyprland.nix
    ./home/cursor.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";


  home.file.".config/alacritty/alacritty.toml".source = ./config/alacritty/alacritty.toml;
  home.file.".config/rofi/config.rasi".source = ./config/rofi/config.rasi;
  home.file.".config/wlogout/layout".source = ./config/wlogout/layout;
  home.file.".config/wlogout/style.css".source = ./config/wlogout/style.css;
  home.file.".config/wlogout/background.png".source = ./config/wlogout/background.png;  

  programs.nixvim.enable = true;
}
