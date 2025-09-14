{ stdenv, lib }:

stdenv.mkDerivation rec {
  pname = "sddm-astronaut-theme";
  version = "1.0";

  # Use the local folder that lives in the flake repo
  src = ./sddm-astronaut-theme;

  dontBuild = true;

  installPhase = ''
    mkdir -p $out
    # copy the theme root (Assets, Themes, Main.qml, metadata.desktop, Fonts, etc.)
    cp -r ./* $out/
  '';

  meta = with lib; {
    description = "SDDM Astronaut theme";
    homepage = "https://github.com/Keyitdev/sddm-astronaut-theme";
    license = licenses.mit;
  };
}
