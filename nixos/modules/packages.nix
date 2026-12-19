{ pkgs, ... }:

{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    # Essentials
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    git
    wget
    curl
    pciutils
    btop
    fastfetch

    # Shell & terminal
    kitty
    starship
    eza
    bat
    cmatrix
    cava

    # Desktop shell
    noctalia
    quickshell
    mako
    xwayland-satellite
    wl-clipboard
    hyprpicker
    socat

    # Polkit
    mate-polkit

    # Files & archives
    file-roller
    ristretto
    kdePackages.filelight
    zip
    unzip
    xdg-user-dirs
    xdg-utils

    # Apps
    brave-origin
    vlc
    libreoffice
    zathura
    gimp
    qbittorrent
    motrix

    # Theming
    nwg-look
  ];
}
