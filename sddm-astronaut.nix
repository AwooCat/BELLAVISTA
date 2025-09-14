{ stdenv, lib }:

stdenv.mkDerivation rec {
  pname = "sddm-astronaut-theme";
  version = "1.0";

  # Point to the actual theme folder
  src = ./../sddm-astronaut-theme;

  # No build needed
  buildPhase = "echo 'No build needed'";

  # Install theme files properly for Nix
  installPhase = ''
    mkdir -p $out
    # Copy only theme files, exclude setup.sh and git metadata
    cp -r Assets Components Fonts Main.qml Themes metadata.desktop README.md LICENSE $out/
  '';

  meta = with lib; {
    description = "SDDM Astronaut theme";
    homepage = "https://github.com/Keyitdev/sddm-astronaut-theme";
    license = lib.licenses.mit;
  };
}
