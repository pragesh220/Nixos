{ ... }:

{
  # ── Memory ──────────────────────────────────────────────────────────
  # zram is cheap, so swap eagerly instead of dropping the page cache.
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    priority = 100;
  };

  # Kill the worst offender instead of freezing the whole machine.
  services.earlyoom.enable = true;

  # ── Kernel tuning ───────────────────────────────────────────────────
  boot.kernel.sysctl = {
    # Memory (values tuned for zram)
    "vm.swappiness" = 150;
    "vm.page-cluster" = 0;
    "vm.vfs_cache_pressure" = 50;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
    "vm.max_map_count" = 2147483642; # SteamOS value, avoids crashes in some games

    # Games: don't throttle processes doing split-lock accesses
    "kernel.split_lock_mitigate" = 0;

    # Less background work
    "kernel.nmi_watchdog" = 0;

    # Network: lower latency under load
    "net.core.default_qdisc" = "fq";
    "net.ipv4.tcp_congestion_control" = "bbr";
  };
  boot.kernelModules = [ "tcp_bbr" ];

  # ── CPU scheduling ──────────────────────────────────────────────────
  # sched_ext scheduler. "Auto" balances battery and speed on a laptop;
  # switch default_mode to "Gaming" for a plugged-in gaming machine.
  # Modes: Auto, Gaming, LowLatency, PowerSave, Server
  services.scx-loader = {
    enable = true;
    config = {
      default_sched = "scx_lavd";
      default_mode = "Auto";
    };
  };

  # Intel thermal management, avoids throttling spikes under load.
  services.thermald.enable = true;
}
