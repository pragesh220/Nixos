{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;

    package = pkgs.steam.override {
      extraPkgs = pkgs: with pkgs; [
        libXScrnSaver
        libXcomposite
        libXdamage
        libXext
        libkrb5
        keyutils
      ];
    };
  };

  programs.gamemode = {
    enable = true;
    enableRenice = true;
    settings.general = {
      renice = 10;
      softrealtime = "auto";
    };
  };

  programs.gamescope.enable = true;

  environment.systemPackages = with pkgs; [
    mangohud
    protonup-qt
    lutris
    steam-run
    wineWow64Packages.stable
    winetricks
    vulkan-tools
  ];

  # Lutris, per game (right-click → Configure → System options):
  #   enable NVIDIA Prime Render Offload, Feral GameMode and MangoHud.
}
