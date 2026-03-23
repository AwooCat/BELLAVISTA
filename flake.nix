{
  description = "Hyprland Gaming NixOS with Home Manager (VueBelle)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, ... }:
  let
    system = "x86_64-linux";
    hostname = "nixos";
    username = "ryu";
    pkgs = nixpkgs.legacyPackages.${system};
    unstable = nixpkgs-unstable.legacyPackages.${system};
  in {

    packages.${system} = {
      sddmAstronautVideo = pkgs.stdenv.mkDerivation {
        pname = "sddm-astronaut-video";
        version = "1.0";
        src = pkgs.lib.cleanSource ./sddm-themes/astronaut-video;
        installPhase = ''
          mkdir -p $out/share/sddm/themes/astronaut-video
          cp -r * $out/share/sddm/themes/astronaut-video/
          sed -i "s|file:///home/ryu/sddm-themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|file://$out/share/sddm/themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|" \
            $out/share/sddm/themes/astronaut-video/Main.qml
        '';
      };
    };

    nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
      inherit system;
      modules = [
        ./configuration.nix

        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.${username} = import ./home.nix;
        }

        ({ pkgs, lib, config, ... }: {
          nixpkgs.config.allowUnfree = true;

          programs.hyprland.enable = true;
          programs.hyprland.withUWSM = true;
          programs.hyprland.xwayland.enable = true;

          environment.systemPackages = with pkgs; [
            hyprland hyprpaper waybar wofi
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

          boot.kernelModules = [ "k10temp" "coretemp" ];

          services.displayManager.sddm = {
            enable = true;
            package = pkgs.kdePackages.sddm;
            theme = "astronaut-video";
            extraPackages = with pkgs; [
              self.packages.${system}.sddmAstronautVideo
              pkgs.qt6.qtmultimedia
              pkgs.qt6.qtvirtualkeyboard
              pkgs.qt6.qtsvg
            ];
            enableHidpi = true;
          };
        })
      ];
    };
  };
}
