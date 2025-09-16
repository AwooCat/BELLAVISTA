{ config, pkgs, lib, ... }:

let
  waybarConfig = ''
{
  "layer": "top",
  "position": "bottom",
  "modules-left": ["custom/launcher"],
  "modules-center": ["clock"],
  "modules-right": ["network","pulseaudio","cpu","memory","tray","battery"],
  "custom/launcher": {
    "exec": "echo '{\"text\": \"\"}'",
    "interval": 0,
    "return-type": "json",
    "on-click": "wofi --show drun",
    "tooltip": "Applications"
  },
  "clock": { "format": "{:%H:%M}" },
  "network": { "format-wifi": " {signalStrength}%", "format-ethernet": " {ifname}", "format-disconnected": "⚠", "on-click": "alacritty -e nmtui" },
  "bluetooth": { "format": "", "on-click": "blueman-applet" },
  "pulseaudio": { "format": " {volume}%", "format-muted": " muted", "on-click": "pamixer -t", "on-scroll-up": "pamixer -i 5", "on-scroll-down": "pamixer -d 5" },
  "cpu": { "format": "🖥 {usage}%", "tooltip": true, "on-click": "alacritty -e btop" },
  "memory": { "format": " {used}/{total} GB", "tooltip": true, "on-click": "alacritty -e htop" },
  "battery": { "format": "🔋 {capacity}%", "low": 40, "critical": 15 },
  "tray": { "icon-size": 16, "spacing": 10 }
}
'';

in {
  home.username = "ryu";
  home.homeDirectory = "/home/ryu";
  home.stateVersion = "25.11";

  # Enable Zsh with Powerlevel10k
  programs.zsh.enable = true;
  programs.zsh.initContent = ''
    export ZSH_CUSTOM="$HOME/.zsh-custom"
    [[ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]] && \
      git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
    source $ZSH_CUSTOM/themes/powerlevel10k/powerlevel10k.zsh-theme

    POWERLEVEL9K_MODE="nerdfont-complete"
    POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(context dir rbenv vcs)
    POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS=(status root_indicator background_jobs history time)
    POWERLEVEL9K_CONTEXT_TEMPLATE=$'\ue795'
    POWERLEVEL9K_CONTEXT_DEFAULT_FOREGROUND='#0abdc6'
    POWERLEVEL9K_CONTEXT_DEFAULT_BACKGROUND='#321959'
    POWERLEVEL9K_DIR_HOME_FOREGROUND='#0abdc6'
    POWERLEVEL9K_DIR_HOME_BACKGROUND='#0b2956'
    POWERLEVEL9K_VCS_CLEAN_FOREGROUND='#ea00d9'
    POWERLEVEL9K_VCS_CLEAN_BACKGROUND='#321959'
    POWERLEVEL9K_VCS_MODIFIED_FOREGROUND='#00ff00'
    POWERLEVEL9K_VCS_MODIFIED_BACKGROUND='#321959'
    POWERLEVEL9K_STATUS_ERROR_FOREGROUND='#ff0000'
    POWERLEVEL9K_STATUS_ERROR_BACKGROUND='#321959'
    POWERLEVEL9K_TIME_BACKGROUND='#321959'
    POWERLEVEL9K_TIME_FOREGROUND='#ea00d9'
    POWERLEVEL9K_TIME_FORMAT='%D{%H:%M}'
  '';

  # Home packages
  home.packages = with pkgs; [
    alacritty waybar swaylock git vim zsh
    jetbrains-mono nerd-fonts.jetbrains-mono
    papirus-icon-theme catppuccin-gtk
    wofi pulseaudio grim slurp gimp pamixer btop htop blueman

    # Shaderbg build
    (pkgs.stdenv.mkDerivation {
      pname = "shaderbg";
      version = "0.0.1";
      src = pkgs.fetchzip {
        url = "https://github.com/Mr-Pine/shaderbg/archive/refs/heads/main.zip";
        sha256 = "J+fRzSTEMlT9oLVZqbstrDxuKiJTAHNTLxB8IPgdom0=";
      };
      nativeBuildInputs = [ pkgs.meson pkgs.ninja pkgs.pkg-config pkgs.libGLU pkgs.wayland pkgs.wayland-scanner ];
      configurePhase = "meson setup builddir";
      buildPhase = "meson compile -C builddir";
      installPhase = ''
        mkdir -p $out/bin
        cp builddir/shaderbg $out/bin/
      '';
    })
  ];

home.file.".config/waybar/config".text = waybarConfig;
home.file.".config/waybar/style.css".text = ''
  * { font-family: "JetBrainsMono Nerd Font Mono", monospace; font-size: 13px; }

  #waybar { background: rgba(0,0,0,0.2); box-shadow: none; }

  #custom-launcher { color: #FF06B5; margin-right: 20px; }
  #clock { color: #FF06B5; margin-left: 20px; margin-right: 20px; }
  #network { color: #FF06B5; margin-left: 40px; margin-right: 20px; }
  #bluetooth { color: #FF06B5; margin-left: 20px; margin-right: 20px; }
  #pulseaudio { color: #FF06B5; margin-left: 20px; margin-right: 20px; }
  #cpu { color: #FF06B5; margin-left: 20px; margin-right: 20px; }
  #memory { color: #FF06B5; margin-left: 20px; margin-right: 20px; }
  #battery { color:#FF06B5; }
  #battery.low { color:#FFD300; }
  #battery.critical { color:#43fbff; }
  #tray { margin-left: 20px; margin-right: 20px; }
'';

  # Alacritty config (flake-friendly)
home.file.".config/alacritty/alacritty.toml".source = ./config/alacritty/alacritty.toml;

  # Hyprland
  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
      bind = [
        "$mod, RETURN, exec, alacritty"
        "$mod, Q, killactive"
        "$mod, F, fullscreen"
        "$mod SHIFT, E, exit"
        "$mod, D, exec, wofi --show drun"
        "$mod, S, exec, bash -c 'TMP_SCREENSHOT=/home/ryu/Pictures/screenshot-$(date +%s).png; grim -g \"$(slurp)\" \"$TMP_SCREENSHOT\" && gimp \"$TMP_SCREENSHOT\"'"
        "$mod, L, exec, librewolf"
        "$mod, M, exec, steam"
        "$mod, SPACE, togglefloating"
      ];
      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];
      exec-once = [
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE"
        "waybar"
        "blueman-applet"
        "shaderbg eDP-1 ~/VUEBELLE/ff06b5.frag"
      ];
      monitor = [ ",preferred,auto,1" ];
      env = [ "XCURSOR_SIZE,24" ];
      input = { kb_layout="ch"; kb_variant="de"; follow_mouse=1; };
      general = { gaps_in=5; gaps_out=20; border_size=2; "col.active_border"="rgba(ff00ffaa)"; "col.inactive_border"="rgba(1a1a1aaa)"; };
    };
    extraConfig = ''
      animations {
        enabled = yes
        bezier = myBezier, 0.05, 0.9, 0.1, 1.05
        animation = windows, 1, 5, myBezier, popin
        animation = windowsOut, 1, 5, default, slide
        animation = fade, 1, 10, default
      }
    '';
  };

  home.enableNixpkgsReleaseCheck = false;
}
