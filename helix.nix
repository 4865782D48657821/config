{ config, pkgs, ... }:

{
  programs.helix = {
    enable = true;
    
    # Standard-Einstellungen
    settings = {
      theme = "catppuccin_frappe";
      
      editor = {
        line-number = "relative";
        cursorline = true;
        color-modes = true;
        idle-timeout = 50; # Schnelleres Popup für Autovervollständigung
        true-color = true;
        
        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };

        indent-guides = {
          render = true;
          character = "┊"; # Subtile Linien
        };

        lsp = {
          display-messages = true;
          display-inlay-hints = true;
        };

        statusline = {
          left = ["mode" "spinner"];
          center = ["file-name"];
          right = ["diagnostics" "selections" "position" "file-encoding" "spacer" "file-type"];
          separator = "│";
          mode.normal = "NORMAL";
          mode.insert = "INSERT";
          mode.select = "SELECT";
        };
      };

      # Deine Keybinds (Beispiele für effizientes Arbeiten)
      keys.normal = {
        "esc" = [ "collapse_selection" "keep_primary_selection" ];
      };
    };

    # Falls du spezifische Sprachen-Server (LSP) brauchst
    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = "${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt";
        }
        {
          name = "rust";
          auto-format = true;
        }
      ];
    };
  };
}
