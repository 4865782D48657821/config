{ config, pkgs, ... }:

{
  # 1. Bat (Catppuccin Frappe Theme)
  programs.bat = {
    enable = true;
    config = {
      theme = "Catppuccin Frappe";
    };
  };

  # 2. Eza (für deine l und tree Aliase)
  programs.eza = {
    enable = true;
    icons = "auto";
  };

  # 3. ZSH Konfiguration
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Oh My Zsh Integration
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
      # Theme leer lassen, da Starship übernimmt
      theme = "";
    };

    # Deine Aliase
    shellAliases = {
      # Sail: Prüft ob Datei existiert, sonst vendor-Pfad
      sail = "[ -f sail ] && sh sail || sh vendor/bin/sail";
      air = "~/bin/air";
      google = "sh opendict.sh";
      gi = "~/bin/gi.sh";

      # Eza-Aliase (übersetzt aus deinem Script)
      l = "eza -hl --hyperlink --header --icons --octal-permissions -a";
      tree = "eza -hl --git --git-repos -T --hyperlink --header --icons --octal-permissions --git-ignore -L=2 -a";

      # Bat (wird oben konfiguriert, Alias zur Sicherheit)
      bat = "bat --theme='Catppuccin Frappe'";
    };

    # Umgebungsvariablen und Pfade
    envExtra = ''
      export PATH=$HOME/bin:$PATH
      export GOPATH=$HOME/go
    '';

    # Alles was am Ende der .zshrc stehen muss (wie starship init)
    initContent = ''
      # Falls du ghcup manuell installiert hast:
      [ -f "$HOME/.ghcup/env" ] && source "$HOME/.ghcup/env"
      
      # Starship wird automatisch durch 'programs.starship.enableZshIntegration' 
      # aus der vorherigen Nachricht eingebunden, du musst es hier nicht manuell eval'en.
      
      readtext() {
        local name="$1"

        bat "notes/$name.md"
        firefox --new-tab "pdf/$name.pdf" &
      }
      worktext() {
        local name="$1"

        firefox --new-tab "pdf/$name.pdf" &
        hx "notes/$name.md"
      }
    '';
  };
}
