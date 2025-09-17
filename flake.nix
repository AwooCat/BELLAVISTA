{
  description = "Hyprland Gaming NixOS with Home Manager (VueBelle)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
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

          # Patch Main.qml to point to the video inside the Nix store
          sed -i "s|file:///home/ryu/sddm-themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|file://\$out/share/sddm/themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|" \
            $out/share/sddm/themes/astronaut-video/Main.qml
        '';
      };
    };

    nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
      inherit system;

      modules = [
        ./configuration.nix

        ({ pkgs, lib, ... }: {
          nixpkgs.config.allowUnfree = true;

          programs.hyprland.enable = true;
          programs.hyprland.withUWSM = true;
          programs.hyprland.xwayland.enable = true;

          environment.systemPackages = with pkgs; [
            hyprland hyprpaper waybar wofi librewolf firefox steam lutris 
            fastfetch kdePackages.okular lm_sensors wine winetricks signal-desktop
            lolcat pcmanfm gvfs udisks2 usbimager simplex-chat-desktop lokinet
            pkgs.qt6.qtbase pkgs.qt6.qtsvg pkgs.qt6.qtmultimedia pkgs.qt6.qtvirtualkeyboard pkgs.qt6.qtwayland
            self.packages.${system}.sddmAstronautVideo
] ++ (with unstable; [
  heroic
]);
          boot.kernelModules = lib.mkForce [ "k10temp" "coretemp" ];

          swapDevices = [
            { device = "/swapfile"; size = 12288; }
          ];

          services.displayManager.sddm = {
            enable = true;
            package = pkgs.kdePackages.sddm;
            theme = "astronaut-video";  # matches folder inside derivation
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

    homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
      inherit pkgs;
      modules = [
        ./home.nix

        {
          home.packages = [
            (pkgs.stdenv.mkDerivation {
              pname = "shaderbg";
              version = "0.0.1";
              src = pkgs.fetchzip {
                url = "https://github.com/Mr-Pine/shaderbg/archive/refs/heads/main.zip";
                sha256 = "J+fRzSTEMlT9oLVZqbstrDxuKiJTAHNTLxB8IPgdom0=";
              };
              nativeBuildInputs = [
                pkgs.meson pkgs.ninja pkgs.pkg-config pkgs.libGLU
                pkgs.wayland pkgs.wayland-scanner
              ];
              configurePhase = "meson setup builddir";
              buildPhase = "meson compile -C builddir";
              installPhase = ''
                mkdir -p $out/bin
                cp builddir/shaderbg $out/bin/
              '';
            })
          ];
        }
      ];
    };
  };
}
