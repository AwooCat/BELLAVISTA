{ inputs, withSystem, ... }:
let
  settings = import ../settings.nix;
in
{
  systems = [ "x86_64-linux" ];

  flake.nixosConfigurations.${settings.hostname} =
    withSystem "x86_64-linux" ({ config, ... }:
      inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {
          username = settings.username;
          hostname = settings.hostname;
          sddmThemePackage = config.packages.sddmAstronautVideo;
          unstable = inputs.nixpkgs-unstable.legacyPackages."x86_64-linux";
};
        modules = [
          ../hosts/${settings.hostname}
          (inputs.import-tree ../modules/nixos)
          inputs.home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.sharedModules = [ inputs.nixvim.homeModules.nixvim ];
            home-manager.extraSpecialArgs = { username = settings.username; };
            home-manager.users.${settings.username} = import ../modules/home;
          }
          ../profiles/${settings.gpu}.nix
        ];
      });
}
