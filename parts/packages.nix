{ ... }:
{
  perSystem = { pkgs, ... }:
  {
    packages.sddmAstronautVideo = pkgs.stdenv.mkDerivation {
      pname = "sddm-astronaut-video";
      version = "1.0";
      src = pkgs.lib.cleanSource ../sddm-themes/astronaut-video;
      installPhase = ''
        mkdir -p $out/share/sddm/themes/astronaut-video
        cp -r * $out/share/sddm/themes/astronaut-video/
        sed -i "s|file:///home/[^/]*/sddm-themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|file://$out/share/sddm/themes/astronaut-video/Backgrounds/emily-in-the-cyberpunk-city.1920x1080.mp4|" \
          $out/share/sddm/themes/astronaut-video/Main.qml
      '';
    };
  };
}
