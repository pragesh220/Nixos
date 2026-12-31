{ pkgs, ... }:

let
  launcher = pkgs.writeShellScriptBin "minecraft-launcher" ''
    # Run on the NVIDIA GPU
    export __NV_PRIME_RENDER_OFFLOAD=1
    export __GLX_VENDOR_LIBRARY_NAME=nvidia

    # Always use the newest SKlauncher AppImage in the folder
    APP="$(ls -v /mnt/D/GAMES/SKlauncher-*.AppImage | tail -n 1)"

    exec ${pkgs.appimage-run}/bin/appimage-run "$APP" "$@"
  '';

  # Shows up in the app launcher
  desktopItem = pkgs.makeDesktopItem {
    name = "sklauncher";
    desktopName = "SKLauncher";
    comment = "Minecraft launcher";
    exec = "${launcher}/bin/minecraft-launcher";
    icon = "applications-games";
    categories = [ "Game" ];
    terminal = false;
  };
in
{
  environment.systemPackages = [ launcher desktopItem ];
}
