{
  description = "Hyprland Gaming NixOS with Home Manager (VueBelle)";

inputs = {
  nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
  nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  home-manager.url = "github:nix-community/home-manager/release-25.11";
  home-manager.inputs.nixpkgs.follows = "nixpkgs";
  nixvim.url = "github:nix-community/nixvim/nixos-25.11";        # ADD THIS
  nixvim.inputs.nixpkgs.follows = "nixpkgs";                     # ADD THIS
};

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, nixvim, ... }:
  let 
  system = "x86_64-linux";
    settings = import ./settings.nix;
    hostname = settings.hostname;
    username = settings.username;
    gpu = settings.gpu;
    pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    unstable = nixpkgs-unstable.legacyPackages.${system};
    gpuProfile = ./profiles/${gpu}.nix;
  in {
    packages.${system} = {
      sddmAstronautVideo = pkgs.stdenv.mkDerivation {
        pname = "sddm-astronaut-video";
        version = "1.0";
        src = pkgs.lib.cleanSource ./sddm-themes/astronaut-video;
        installPhase = ''
          mkdir -p $out/share/sddm/themes/astronaut-video
          cp -r * $out/share/sddm/themes/astronaut-video/
          sed -i "s|file:///home/${username}/sddm-themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|file://$out/share/sddm/themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|" \
            $out/share/sddm/themes/astronaut-video/Main.qml
        '';
      };
    };

    nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = { inherit username; };
      modules = [
        ./configuration.nix
        gpuProfile
        home-manager.nixosModules.home-manager
        {
        home-manager.useGlobalPkgs = true;
        home-manager.useUserPackages = true;
        home-manager.sharedModules = [ nixvim.homeModules.nixvim ];
        home-manager.users.${username} = import ./home.nix;
        home-manager.extraSpecialArgs = { inherit username; };
        }
          (import ./packages.nix { inherit pkgs unstable self system; })
          ];
    };
    templates.default = {
      path = ./.;
      description = "VueBelle - Hyprland gaming NixOS flake";
    };
  };
}
