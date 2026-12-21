# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ inputs, pkgs, ... }:

{
  imports = [
    inputs.mangowm.nixosModules.mango
    ./hardware-configuration.nix # Include the results of the hardware scan.

    ./modules/desktop.nix
    ./modules/packages.nix
    ./modules/codecs.nix
    ./modules/programming.nix
    ./modules/fish.nix
    ./modules/ly.nix

    ./modules/nvidia.nix
    ./modules/performance.nix
    ./modules/gaming.nix
    ./modules/minecraft.nix
  ];

  # ── Boot ────────────────────────────────────────────────────────────
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10; # keep /boot tidy
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.tmp.cleanOnBoot = true;

  # ── Networking ──────────────────────────────────────────────────────
  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # ── Locale ──────────────────────────────────────────────────────────
  # Set your time zone.
  time.timeZone = "Asia/Kathmandu";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";

  # ── User ────────────────────────────────────────────────────────────
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.pragesh220 = {
    isNormalUser = true;
    description = "Pragesh";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
  };

  # ── Nix ─────────────────────────────────────────────────────────────
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # nix-ld: run unpatched binaries (for Nix-ID)
  programs.nix-ld.enable = true;

  nix = {
    settings = {
      # Enable Flakes
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };

    # Auto cleanup
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  # # Cuda binary cache
  # nix.settings = {
  #   substituters = [ "https://cache.nixos-cuda.org" ];
  #   trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
  # };

  # ── Storage ─────────────────────────────────────────────────────────
  # Enable Fstrim
  services.fstrim.enable = true;

  # Automatically mount secondary HDD on boot
  fileSystems."/mnt/D" = {
    device = "/dev/disk/by-uuid/98d7baf9-06fa-4a9b-86e3-543b24b5674b";
    fsType = "ext4";
    options = [ "defaults" "nofail" "noatime" "x-gvfs-show" ];
  };

  # ── Virtualisation ──────────────────────────────────────────────────
  # Enable KVM / libvirt virtualization
  virtualisation.libvirtd.enable = true;

  # ── Other (disabled) ────────────────────────────────────────────────
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}
