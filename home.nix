{ config, pkgs, lib, username, ... }:
let
  waybarConfig = ''
{
  "layer": "top",
  "position": "bottom",
  "height": 36,
"modules-left": ["custom/launcher"],
"modules-center": ["clock"],
"modules-right": ["cpu","memory","network","pulseaudio","battery","tray","custom/lock","custom/power"],
  "custom/launcher": {
    "exec": "echo '{\"text\": \"󱄅\"}'",
    "interval": "once",
    "return-type": "json",
    "on-click": "rofi -show drun",
    "tooltip": false
  },
  "custom/sep": {
    "format": "|",
    "interval": "once",
    "tooltip": false
  },
  "custom/lock": {
    "format": "󰌾",
    "on-click": "hyprctl dispatch exit",
    "tooltip": false
  },
  "custom/power": {
    "format": "⏻",
    "on-click": "wlogout",
    "tooltip": false
  },
  "clock": {
    "format": "󰥔 {:%H:%M}",
    "format-alt": "󰃭 {:%a %d %b}",
    "tooltip": false
  },
  "network": {
    "format-wifi": "󰤨 {signalStrength}%",
    "format-ethernet": "󰈀 {ifname}",
    "format-disconnected": "󰤭",
    "on-click": "alacritty -e nmtui",
    "tooltip": false
  },
  "pulseaudio": {
    "format": "󰕾 {volume}%",
    "format-muted": "󰖁",
    "on-click": "pamixer -t",
    "on-scroll-up": "pamixer -i 5",
    "on-scroll-down": "pamixer -d 5",
    "tooltip": false
  },
  "cpu": {
    "format": "󰻠 {usage}%",
    "interval": 2,
    "on-click": "alacritty -e btop",
    "tooltip": false
  },
  "memory": {
    "format": "󰍛 {used:0.1f}G",
    "interval": 2,
    "on-click": "alacritty -e htop",
    "tooltip": false
  },
  "battery": {
    "format": "󰁹 {capacity}%",
    "format-charging": "󰂄 {capacity}%",
    "format-discharging": "󰂃 {capacity}%",
    "states": { "warning": 40, "critical": 15 },
    "tooltip": false
  },
  "tray": {
    "icon-size": 16,
    "spacing": 8
  }
}
'';
in {
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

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
programs.zsh = {
    enable = true;
    plugins = [{
      name = "powerlevel10k";
      src = pkgs.zsh-powerlevel10k;
      file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
    }];
    initContent = ''
      POWERLEVEL9K_MODE="nerdfont-complete"
      POWERLEVEL9K_LEFT_PROMPT_ELEMENTS=(dir vcs)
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
  };
  home.packages = with pkgs; [
    alacritty waybar swaylock wlogout git vim zsh
    jetbrains-mono nerd-fonts.jetbrains-mono
    papirus-icon-theme catppuccin-gtk
    rofi pulseaudio grim slurp gimp pamixer btop htop blueman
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
  home.file.".config/waybar/config".text = waybarConfig;
  home.file.".config/waybar/style.css".text = ''
    * {
      font-family: "JetBrainsMono Nerd Font", monospace;
      font-size: 14px;
      border: none;
      border-radius: 0;
      min-height: 0;
    }
    #waybar {
      background: rgba(10, 5, 20, 0.85);
      border-top: 1px solid rgba(255, 6, 181, 0.3);
      color: #FF06B5;
    }
    #custom-launcher {
      color: #FF06B5;
      font-size: 20px;
      padding: 0 12px;
    }
    #custom-sep {
      color: rgba(255, 6, 181, 0.3);
      padding: 0 4px;
    }
    #clock {
      color: #FF06B5;
      padding: 0 12px;
    }
    #cpu, #memory {
      color: #0abdc6;
      padding: 0 10px;
    }
    #network, #pulseaudio {
      color: #FF06B5;
      padding: 0 10px;
    }
    #battery {
      color: #FF06B5;
      padding: 0 10px;
    }
    #battery.warning {
      color: #FFD300;
    }
    #battery.critical {
      color: #43fbff;
    }
    #tray {
      padding: 0 8px;
    }
    #custom-lock {
      color: #0abdc6;
      padding: 0 10px;
      font-size: 16px;
    }
    #custom-power {
      color: #FF06B5;
      padding: 0 12px;
      font-size: 16px;
    }
    #custom-lock:hover, #custom-power:hover {
      background: rgba(255, 6, 181, 0.15);
    }
  '';
  home.file.".config/alacritty/alacritty.toml".source = ./config/alacritty/alacritty.toml;
  home.file.".config/rofi/config.rasi".source = ./config/rofi/config.rasi;
  home.file.".config/wlogout/layout".source = ./config/wlogout/layout;
  home.file.".config/wlogout/style.css".source = ./config/wlogout/style.css;
  home.file.".config/wlogout/background.png".source = ./config/wlogout/background.png;  
  wayland.windowManager.hyprland = {
    enable = true;
    settings = {
      "$mod" = "SUPER";
      bind = [
        "$mod, RETURN, exec, alacritty"
        "$mod, Q, killactive"
        "$mod, F, fullscreen"
        "$mod SHIFT, E, exit"
        "$mod, D, exec, rofi -show drun"
        "$mod, S, exec, bash -c 'TMP_SCREENSHOT=$HOME/Pictures/screenshot-$(date +%s).png; grim -g \"$(slurp)\" \"$TMP_SCREENSHOT\" && gimp \"$TMP_SCREENSHOT\"'"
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
        "shaderbg --fps 60 eDP-1 ${./synthwave.frag}"
      ];
      monitor = [ ",preferred,auto,1" ];
      env = [ "XCURSOR_SIZE,24" ];
      input = { kb_layout = "ch"; kb_variant = "de"; follow_mouse = 1; };
      general = {
        gaps_in = 5;
        gaps_out = 20;
        border_size = 2;
        "col.active_border" = "rgba(ff00ffaa)";
        "col.inactive_border" = "rgba(1a1a1aaa)";
      };
      decoration = {
        blur = {
          enabled = true;
          size = 8;
          passes = 2;
        };
      };
    };
    extraConfig = ''
      animations {
        enabled = yes
        bezier = myBezier, 0.05, 0.9, 0.1, 1.05
        animation = windows, 1, 5, myBezier, popin
        animation = windowsOut, 1, 5, default, slide
        animation = fade, 1, 10, default
      }
        layerrule = blur, rofi
  layerrule = ignorezero, rofi
  layerrule = blur, logout_dialog
  layerrule = ignorezero, logout_dialog
'';
  };

  programs.nixvim.enable = true;
}
