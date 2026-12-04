{ config, pkgs, ... }:

{
  imports = [
    ./open-webui.nix
    ./newsboat.nix
    ./thinkpad.nix
    ./thunderbird-theme.nix
    ./music-backup.nix
    ./obsidian-backup.nix
    ./starship.nix
    ./zellij.nix
    ./zsh.nix
    ./helix.nix
    ./btop.nix
    ./sway.nix
    ./youtube.nix
    ./firefox-performance.nix
  ];


  # Benutzername und Home-Verzeichnis
  home.username = "fast";
  home.homeDirectory = "/home/fast";

  # Git so konfigurieren, dass es Helix für Commits nutzt
  programs.git = {
    enable = true;
  };


  # Pakete, die keine eigene Config brauchen, aber installiert sein sollen
  home.packages = with pkgs; [
    eza
    fd
    ripgrep
    bat
    gh # GitHub CLI
    glow
    wl-clipboard
    foot
    wishlist
    obsidian
    keepassxc
    pkgs.codex
    thunderbird
  ];


  home.sessionPath = [
    "${config.home.homeDirectory}/.codex/packages/standalone/releases/0.172.0-x86_64-unknown-linux-musl"
  ];

  wayland.windowManager.sway.config.terminal = "foot";

  #mnt tca filesystem
  # home.file."remotefs".source = config.lib.file.mkOutOfStoreSymlink "/mnt/remote-files";

  # Home Manager Version (nicht ändern, außer bei System-Upgrades)
  home.stateVersion = "25.11";

  # Home Manager lässt sich selbst verwalten
  programs.home-manager.enable = true;
}
