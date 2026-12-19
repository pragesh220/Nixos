{ pkgs, ... }:

{
  home.username = "pragesh220";
  home.homeDirectory = "/home/pragesh220";
  home.stateVersion = "26.11"; # keep at the version you first chose

  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    adwaita-icon-theme
    papirus-folders
  ];

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Amber";
    size = 24;
  };

  gtk = {
    enable = true;
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraConfig."gtk-application-prefer-dark-theme" = 1;
    gtk4.extraConfig."gtk-application-prefer-dark-theme" = 1;
  };

  # Starship itself is initialised in modules/fish.nix; this only supplies the config.
  xdg.configFile."starship.toml".source = ./starship.toml;

  home.sessionVariables.EDITOR = "nvim";

  programs.home-manager.enable = true;
}
