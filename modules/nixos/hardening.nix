{ username, ... }:
{
  # Kernel hardening
  boot.kernel.sysctl = {
    "kernel.kptr_restrict" = 2;
    "kernel.dmesg_restrict" = 1;
    "kernel.sysrq" = 0;
    "fs.protected_hardlinks" = 1;
    "fs.protected_symlinks" = 1;
    "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
    "net.ipv4.conf.all.rp_filter" = 1;
    "net.ipv4.conf.all.accept_source_route" = 0;
    "net.ipv4.conf.all.send_redirects" = 0;
    "kernel.core_pattern" = "|/bin/false";
    "kernel.yama.ptrace_scope" = 1;
    "net.ipv4.tcp_syncookies" = 1;
    "net.ipv4.tcp_syn_retries" = 2;
    "net.ipv4.tcp_synack_retries" = 2;
    "net.ipv4.tcp_max_syn_backlog" = 4096;
  };

  # Service hardening
  systemd.services.iwd.serviceConfig = {
    PrivateTmp = true;
    ProtectHome = true;
    NoNewPrivileges = true;
    ProtectSystem = "strict";
    ProtectKernelLogs = true;
    ProtectHostname = true;
  };

  systemd.services.systemd-timesyncd.serviceConfig = {
    PrivateTmp = true;
    ProtectHome = true;
    NoNewPrivileges = true;
  };

  # Nix store protection
  nix.settings.allowed-users = [ "@wheel" "root" username ];
  nix.settings.trusted-users = [ "root" ];
}
