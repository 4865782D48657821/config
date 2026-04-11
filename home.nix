{ config, pkgs, ... }:

{
  imports = [
    ./starship.nix
    ./zellij.nix
    ./zsh.nix
    ./helix.nix
    ./btop.nix
  ];


  # Benutzername und Home-Verzeichnis
  home.username = "fast";
  home.homeDirectory = "/home/fast";

  home.sessionVariables = {
    EDITOR = "hx";
    VISUAL = "hx";
  };

  # Git so konfigurieren, dass es Helix für Commits nutzt
  programs.git = {
    enable = true;
    extraConfig = {
      core.editor = "hx";
    };
  };


  # Pakete, die keine eigene Config brauchen, aber installiert sein sollen
  home.packages = with pkgs; [
    eza
    fd
    ripgrep
    bat
    gh # GitHub CLI
  ];

  wayland.windowManager.sway.config.terminal = "foot";

  # Home Manager Version (nicht ändern, außer bei System-Upgrades)
  home.stateVersion = "23.11";

  # Home Manager lässt sich selbst verwalten
  programs.home-manager.enable = true;
}
