# VueBelle

A reproducible Hyprland-based NixOS flake setup focused on gaming and aesthetics.

Features

- Hyprland 0.52.1 with UWSM
- Synthwave/neon visual aestheitc
- SDDM with cyberpunk video login screen
- Rofi pink synthwave glassmorphism luncher
- Waybar with custom synthwave styling
- wlogout with frosted blur effect
- Shaderbg animated wallpaper
- Security hardened (firewall, kernel params, DNS over HTTPS via Quad9, MAC randomization)
- Multi GPU profile support

Requirements

- NixOS 25.11
- x86_64 system

GPU Profiles

Edit settings.nix and set gpu to one of:

Your hardware / gpu =
NVIDIA only (PRIME) / nvidia-prime
AMD only / amd
Intel only / intel
Intel + NVIDIA / intel-nvidia

Deploy

git clone https://codeberg.org/NIXNEWB/VUEBELLE
cd VUEBELLE
nano settings.nix
sudo nixos-rebuild switch --flake .#nixos

Structure

- flake.nix — entry point
- configuration.nix — system config
- home.nix — user config via home-manager
- settings.nix — machine specific setings
- packages.nix — system packages
- profiles/ — GPU driver profiles
- config/ — app configs (rofi, waybar, wlogout, alacritty)


                ___   __              
         /¯\    \  \ /  ;             
         \  \    \  v  /              
      /¯¯¯   ¯¯¯¯\\   /  /\           
     ’————————————·\  \ /  ;          
          /¯¯;      \ //  /_          
    _____/  /        ‘/     \         
    \      /,        /  /¯¯¯¯         
     ¯¯/  // \      /__/              
      .  / \  \·————————————.         
       \/  /   \\_____   ___/         
          /  ,  \     \  \            
          \_/ \__\     \_/            
