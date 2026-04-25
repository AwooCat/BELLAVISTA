{ pkgs, ... }:

{
  home.pointerCursor = let
    getFrom = url: hash: name: {
      gtk.enable = true;
      x11.enable = true;
      name = name;
      size = 24;
      package = pkgs.runCommand "moveUp" {} ''
        mkdir -p $out/share/icons
        ln -s ${pkgs.fetchzip { url = url; hash = hash; }} $out/share/icons/${name}
      '';
    };
  in getFrom
    "https://github.com/ful1e5/fuchsia-cursor/releases/download/v2.0.0/Fuchsia.tar.gz"
    "sha256:07ilhljdmr9kjs695fz6gmryxqijdhi8nxy0fiaaqkbsbvz100bf"
    "Fuchsia";
}
