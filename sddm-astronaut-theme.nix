{ pkgs }:

pkgs.stdenv.mkDerivation {
  pname = "sddm-astronaut-theme";
  version = "1.0";

  src = pkgs.lib.cleanSource ./sddm-themes/sddm-astronaut-theme;

  installPhase = ''
    mkdir -p $out/share/sddm/themes
    cp -r $src/* $out/share/sddm/themes/
  '';
}
