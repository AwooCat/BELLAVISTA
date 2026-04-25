{ ... }:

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
}
