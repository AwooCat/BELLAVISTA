{ inputs, withSystem, ... }:
let
  hosts = {
    vuebelle = {
      username = "ryu";
      gpu = "nvidia-prime";
      system = "x86_64-linux";
    };
  };
in
{
  systems = [ "x86_64-linux" "aarch64-linux" ];
  flake.nixosConfigurations = builtins.mapAttrs (hostname: host:
    withSystem host.system ({ config, ... }:
      inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {
          username = host.username;
          hostname = hostname;
          sddmThemePackage = config.packages.sddmAstronautVideo;
          unstable = inputs.nixpkgs-unstable.legacyPackages.${host.system};
        };
        modules = [
          ../hosts/${hostname}
          (inputs.import-tree ../modules/nixos)
           inputs.sops-nix.nixosModules.sops     
           inputs.home-manager.nixosModules.home-manager
           {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.sharedModules = [ inputs.nixvim.homeModules.nixvim ];
            home-manager.extraSpecialArgs = { username = host.username; };
            home-manager.users.${host.username} = import ../modules/home;
          }
          ../profiles/${host.gpu}.nix
        ];
      })
  ) hosts;
  flake.templates.default = {
    path = ../.;
    description = "VueBelle — Nyancat NixOS";
  };
}
