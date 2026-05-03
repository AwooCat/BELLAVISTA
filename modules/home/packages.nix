{ pkgs, ... }:

{
  home.packages = with pkgs; [
    alacritty waybar swaylock wlogout git vim zsh
    jetbrains-mono nerd-fonts.jetbrains-mono
    papirus-icon-theme catppuccin-gtk
    rofi pulseaudio grim slurp gimp pamixer btop htop blueman brightnessctl libnotify
    (pkgs.stdenv.mkDerivation {
      pname = "shaderbg";
      version = "0.0.1";
      src = pkgs.fetchzip {
        url = "https://github.com/Mr-Pine/shaderbg/archive/refs/heads/main.zip";
        sha256 = "J+fRzSTEMlT9oLVZqbstrDxuKiJTAHNTLxB8IPgdom0=";
      };
      nativeBuildInputs = [
        pkgs.meson pkgs.ninja pkgs.pkg-config
        pkgs.libGLU pkgs.wayland pkgs.wayland-scanner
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
