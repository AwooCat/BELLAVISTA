{ ... }:

let
   waybarConfig = ''
{
"layer": "top",
"position": "top",
"height": 36,
"margin-top": 8,
"margin-left": 12,
"margin-right": 12,
"modules-left": ["custom/launcher"],"modules-center": ["clock"],
"modules-right": ["cpu","memory","network","pulseaudio","backlight","battery","tray","custom/lock","custom/power"],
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
  "backlight": {
  "device": "amdgpu_bl2",
  "format": "{icon} {percent}%",
  "format-icons": ["󰃞", "󰃟", "󰃠"],
  "on-scroll-up": "brightnessctl set +5%",
  "on-scroll-down": "brightnessctl set 5%-",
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
      font-size: 13px;
      border: none;
      border-radius: 0;
      min-height: 0;
    }

    #waybar {
      background: rgba(12, 8, 0, 0.86);
      border: 1px solid rgba(255, 210, 0, 0.2);
      border-radius: 12px;
      color: #ffffff;
      box-shadow: 0 0 20px rgba(255, 210, 0, 0.08);
    }

    #custom-launcher,
    #clock,
    #cpu, #memory,
    #network, #pulseaudio,
    #battery,
    #custom-lock, #custom-power,
    #tray {
      border-radius: 8px;
      padding: 2px 10px;
      margin: 4px 2px;
      transition: background 0.2s ease;
    }

    #custom-launcher {
      color: #CC44FF;
      font-size: 20px;
      padding: 0 14px;
      margin: 0;
      border-radius: 12px 0 0 12px;
      background: rgba(204, 68, 255, 0.08);
    }

    #custom-launcher:hover {
      background: rgba(204, 68, 255, 0.2);
    }

    #clock {
      color: #FFD200;
      background: rgba(255, 255, 255, 0.07);
      font-weight: bold;
      letter-spacing: 0.04em;
      padding: 2px 16px;
    }

    #cpu {
      color: #FF4444;
      background: rgba(255, 68, 68, 0.08);
    }

    #cpu:hover {
      background: rgba(255, 68, 68, 0.2);
    }

    #memory {
      color: #FF8C00;
      background: rgba(255, 140, 0, 0.08);
    }

    #memory:hover {
      background: rgba(255, 140, 0, 0.2);
    }

    #network {
      color: #FFD200;
      background: rgba(255, 210, 0, 0.08);
    }

    #network:hover {
      background: rgba(255, 210, 0, 0.2);
    }

    #pulseaudio {
      color: #39FF14;
      background: rgba(57, 255, 20, 0.08);
    }

    #pulseaudio:hover {
      background: rgba(57, 255, 20, 0.2);
    }

    #battery {
      color: #00B4FF;
      background: rgba(0, 180, 255, 0.08);
    }

    #battery:hover {
      background: rgba(0, 180, 255, 0.2);
    }

    #battery.warning {
      color: #FF8C00;
      background: rgba(255, 140, 0, 0.12);
    }

    #battery.critical {
      color: #FF4444;
      background: rgba(255, 68, 68, 0.12);
    }

    #tray {
      padding: 0 8px;
    }

    #custom-lock {
      color: #7B5EA7;
      background: rgba(123, 94, 167, 0.08);
      font-size: 15px;
    }

    #custom-lock:hover {
      background: rgba(123, 94, 167, 0.25);
    }

    #custom-power {
      color: #CC44FF;
      background: rgba(204, 68, 255, 0.08);
      font-size: 15px;
      border-radius: 0 12px 12px 0;
      margin-right: 0;
      padding-right: 14px;
    }
    #backlight {
  color: #FF8C00;
  background: rgba(255, 140, 0, 0.08);
}

#backlight:hover {
  background: rgba(255, 140, 0, 0.2);
}
    #custom-power:hover {
      background: rgba(204, 68, 255, 0.25);
    }
  '';
}
