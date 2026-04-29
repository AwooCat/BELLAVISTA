{ pkgs, ... }:
{
  programs.firejail = {
    enable = true;
    wrappedBinaries = {
      librewolf = {
        executable = "${pkgs.librewolf}/bin/librewolf";
        profile = "${pkgs.firejail}/etc/firejail/librewolf.profile";
        extraArgs = [
          "--ignore=private-dev"
          "--dbus-user.talk=org.freedesktop.Notifications"
        ];
      };
      firefox = {
        executable = "${pkgs.firefox}/bin/firefox";
        profile = "${pkgs.firejail}/etc/firejail/firefox.profile";
        extraArgs = [
          "--ignore=private-dev"
          "--dbus-user.talk=org.freedesktop.Notifications"
        ];
      };
      signal-desktop = {
        executable = "${pkgs.signal-desktop}/bin/signal-desktop --use-tray-icon";
        profile = "${pkgs.firejail}/etc/firejail/signal-desktop.profile";
        extraArgs = [
          "--env=NIXOS_OZONE_WL=1"
          "--dbus-user.talk=org.kde.StatusNotifierWatcher"
        ];
      };
    };
  };
}
