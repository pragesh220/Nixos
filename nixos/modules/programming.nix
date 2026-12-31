{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Toolchains
    gcc
    gnumake
    cmake
    gdb
    python3
    jdk25
    php
    phpPackages.composer
    nodejs

    # Rust
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy

    # Misc
    sqlite
    zed-editor
  ];
}
