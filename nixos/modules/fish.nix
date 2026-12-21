{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting ""
      starship init fish | source

      function run-gui-root
        xhost +SI:localuser:root >/dev/null
        sudo -E $argv
        xhost -SI:localuser:root >/dev/null
      end
    '';

    shellAliases = {
      # ls → eza
      ls = "eza -al --color=always --group-directories-first --icons=always";
      la = "eza -a --color=always --group-directories-first --icons=always";
      ll = "eza -l --color=always --group-directories-first --icons=always";
      lt = "eza -aT --color=always --group-directories-first --icons=always";

      # Navigation
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";
      "....." = "cd ../../../..";

      # Utilities
      cat = "bat";
      v = "nvim";
      vim = "nvim";
      wget = "wget -c ";
      grep = "grep --color=auto";
      fgrep = "fgrep --color=auto";
      egrep = "egrep --color=auto";
      dir = "dir --color=auto";
      vdir = "vdir --color=auto";
      tarnow = "tar -acf ";
      untar = "tar -zxvf ";
      psmem = "ps auxf | sort -nr -k 4";
      psmem10 = "ps auxf | sort -nr -k 4 | head -10";
      hw = "hwinfo --short";
      tb = "nc termbin.com 9999";
      jctl = "journalctl -p 3 -xb";

      # NixOS (works from any directory)
      update = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      cleanup = "sudo nix-collect-garbage -d";
    };
  };

  users.users.pragesh220.shell = pkgs.fish;
}

