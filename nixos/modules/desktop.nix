{ lib, pkgs, ... }:

{
  # ── Compositor ──────────────────────────────────────────────────────
  # Enable Niri
  programs.niri.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # xdg.portal.config.niri = {
  #   "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ]; # or "kde"
  # };

  # ── Polkit ──────────────────────────────────────────────────────────
  security.polkit.enable = true;
  security.wrappers.pkexec.enable = lib.mkForce true;

  # Enable mate-polkit
  systemd.user.services.polkit-mate-authentication-agent-1 = {
    description = "polkit-mate-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.mate-polkit}/libexec/polkit-mate-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  # ── Hardware / power ────────────────────────────────────────────────
  # Enable bluetooth
  hardware.bluetooth.enable = true;

  # Enable power-profiles-daemon
  services.power-profiles-daemon.enable = true; # Or services.tuned.enable
  services.upower.enable = true;

  # ── File manager (Thunar and plugins) ───────────────────────────────
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-archive-plugin
      thunar-volman
    ];
  };
  services.gvfs.enable = true;
  services.tumbler.enable = true;

  # ── Fonts ───────────────────────────────────────────────────────────
  fonts.packages = with pkgs; [ google-fonts ];
}
