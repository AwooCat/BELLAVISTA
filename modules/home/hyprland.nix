{ ... }:

{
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
        "shaderbg --fps 60 eDP-1 ${../../fractal_cartoon.frag}"
      ];
      monitor = [ ",preferred,auto,1" ];
      env = [ "XCURSOR_SIZE,24" ];
      windowrulev2 = [
  "noanim, class:^(net-runelite-client-RuneLite)$"
  "noborder, class:^(net-runelite-client-RuneLite)$"
  "noinitialfocus, class:^(net-runelite-client-RuneLite)$, floating:1"
];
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
}
