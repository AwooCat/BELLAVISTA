VueBelle / nyancat
A reproducible Hyprland-based NixOS flake setup focused on gaming and aestheitcs.

Features
- Hyprland 0.52.1 with UWSM
- Nyancat fractal shader animated wallpaper
- SDDM with cyberpunk video login screen
- Rofi pink synthwave glassmorphism luncher
- Waybar with custom nyancat styling
- wlogout with frosted blur effect
- iwd standalone wifi (no NetworkManager)
- Quad9 DNS over TLS with Domains=~. override
- ProtonVPN WireGuard (manual start)
- sops-nix secret managment
- earlyoom memory protection
- Security hardened (firewall, kernel params, MAC randomization)
- Multi GPU profile support

Requirements
- NixOS 25.11
- x86_64 system

GPU Profiles
Add your host to parts/nixos.nix and set gpu to one of:
Your hardware / gpu =
NVIDIA only (PRIME) / nvidia-prime
AMD only / amd
Intel only / intel
Intel + NVIDIA / intel-nvidia

Deploy
git clone https://codeberg.org/NIXNEWB/VUEBELLE
cd VUEBELLE
git checkout nyancat
sudo nixos-rebuild switch --flake .#vuebelle

Structure
- flake.nix — entry point
- parts/ — flake outputs (nixos, packages)
- hosts/ — per host configration
- modules/nixos/ — system modules
- modules/home/ — user modules via home-manager
- profiles/ — GPU driver profiles
- secrets/ — sops-nix encrypted secrets
- config/ — app configs (rofi, waybar, wlogout, alacritty)
- shaderbg/ — nyancat shader background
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
