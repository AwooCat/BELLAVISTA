{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation rec {
  pname = "shaderbg";
  version = "2024-11-26";

  src = pkgs.fetchurl {
    url = "https://github.com/Mr-Pine/shaderbg/archive/cf9b135.tar.gz";
    sha256 = "0vd23pw20z0h5x9p602k48m6wg5c5nxsjndml3ym8cn44k6x3rr7";
  };

  nativeBuildInputs = [
    pkgs.meson
    pkgs.ninja
    pkgs.pkg-config
    pkgs.wayland-protocols  # provides wayland-scanner
  ];

  buildInputs = [
    pkgs.glew
    pkgs.mesa  # OpenGL
    pkgs.wayland
  ];

  # ✅ Correct: list of strings
  mesonFlags = [
    "--prefix=$out"
    "--libdir=$out/lib"
    "--buildtype=plain"
    "-Dauto_features=enabled"
    "-Dwrap_mode=nodownload"
  ];

  configurePhase = ''
    meson setup build ${concatStringsSep " " mesonFlags}
  '';

  buildPhase = ''
    meson compile -C build
  '';

  installPhase = ''
    meson install -C build
  '';

  meta = with pkgs.lib; {
    description = "Render shaders as wallpaper for Wayland (wlr-layer-shell)";
    homepage = "https://github.com/Mr-Pine/shaderbg";
    license = licenses.gpl3;
    maintainers = with maintainers; [ ];
    platforms = platforms.linux;
  };
}
