# Sapper-inspired ThinkPad palette. Import after the existing program modules.
{ config, lib, ... }:
let
  c = {
    black = "#101010"; panel = "#191919"; graphite = "#262626";
    border = "#454545"; muted = "#969696"; white = "#e6e6e6";
    red = "#e32732"; redLight = "#ff6670";
    green = "#a8b890"; yellow = "#d4ba80"; blue = "#9aafc4";
  };
  force = lib.mkForce;
  frame = border: background: text: {
    inherit border background text;
    indicator = c.red; childBorder = border;
  };
in {
  imports = [
    (import ./firefox-theme.nix { palette = c; })
    (import ./bat-theme.nix { palette = c; })
    (import ./glow-theme.nix { palette = c; })
  ];

  programs.helix = {
    settings.theme = force "thinkpad";
    themes.thinkpad = {
      inherits = "default";
      palette = c;
      "ui.background" = { fg = "white"; bg = "black"; };
      "ui.text" = "white";
      "ui.text.focus" = { fg = "white"; bg = "graphite"; };
      "ui.window" = "border";
      "ui.menu" = { fg = "white"; bg = "panel"; };
      "ui.menu.selected" = { fg = "white"; bg = "graphite"; modifiers = [ "bold" ]; };
      "ui.popup" = { fg = "white"; bg = "panel"; };
      "ui.help" = { fg = "white"; bg = "panel"; };
      "ui.statusline" = { fg = "white"; bg = "graphite"; };
      "ui.statusline.inactive" = { fg = "muted"; bg = "panel"; };
      "ui.statusline.normal" = { fg = "black"; bg = "white"; modifiers = [ "bold" ]; };
      "ui.statusline.insert" = { fg = "black"; bg = "green"; };
      "ui.statusline.select" = { fg = "black"; bg = "yellow"; };
      "ui.cursor" = { fg = "black"; bg = "white"; };
      "ui.cursor.primary" = { fg = "black"; bg = "redLight"; };
      "ui.cursorline.primary" = { bg = "panel"; };
      "ui.selection" = { bg = "graphite"; };
      "ui.selection.primary" = { bg = "border"; };
      "ui.linenr" = "muted";
      "ui.linenr.selected" = "redLight";
      "ui.virtual" = "border";
      "ui.virtual.inlay-hint" = "muted";
      "comment" = { fg = "muted"; modifiers = [ "italic" ]; };
      "keyword" = "redLight"; "operator" = "white";
      "function" = "white"; "type" = "blue"; "string" = "green";
      "constant" = "yellow"; "variable" = "white";
      "punctuation" = "muted"; "attribute" = "blue";
      "markup.heading" = { fg = "white"; modifiers = [ "bold" ]; };
      "markup.link.url" = { fg = "redLight"; modifiers = [ "underlined" ]; };
      "error" = "redLight"; "warning" = "yellow"; "info" = "blue"; "hint" = "muted";
      "diff.plus" = "green"; "diff.minus" = "redLight"; "diff.delta" = "yellow";
    };
  };

  programs.zellij.settings = {
    theme = force "thinkpad";
    themes.thinkpad = {
      bg = c.panel; fg = c.white; black = c.black; white = c.white;
      red = c.redLight; green = c.red; yellow = c.yellow;
      blue = c.blue; magenta = c.muted; cyan = c.white; orange = c.redLight;
    };
  };

  programs.starship.settings = {
    palette = force "thinkpad";
    palettes.thinkpad = c;
    format = force "$username$directory$git_branch$git_status$nix_shell$rust$golang$nodejs$python$cmd_duration$line_break$character";
    username = {
      style_user = force "bold white"; style_root = force "bold redLight";
      format = force "[$user]($style) ";
    };
    directory = { style = force "bold white"; format = force "[$path]($style) "; };
    git_branch = { style = force "muted"; format = force "[$symbol $branch]($style) "; };
    git_status = { style = force "redLight"; format = force "[($all_status$ahead_behind)]($style) "; };
    nix_shell = { style = "muted"; format = "[nix:$state]($style) "; };
    rust = { style = force "muted"; format = force "[$symbol($version)]($style) "; };
    golang = { style = force "muted"; format = force "[$symbol($version)]($style) "; };
    nodejs = { style = force "muted"; format = force "[$symbol($version)]($style) "; };
    python = { style = force "muted"; format = force "[$symbol($version)( $virtualenv)]($style) "; };
    cmd_duration = { style = force "muted"; format = force "[$duration]($style) "; };
    character = {
      success_symbol = force "[❯](bold red)"; error_symbol = force "[✗](bold redLight)";
      vimcmd_symbol = force "[❮](bold white)";
      vimcmd_replace_one_symbol = force "[❮](bold redLight)";
      vimcmd_replace_symbol = force "[❮](bold redLight)";
      vimcmd_visual_symbol = force "[❮](bold yellow)";
    };
  };

  programs.foot = {
    enable = true;
    settings.main.font = "monospace:size=12";
    settings.colors = lib.mapAttrs (_: lib.removePrefix "#") {
      background = c.black; foreground = c.white;
      regular0 = c.panel; regular1 = c.red; regular2 = c.green; regular3 = c.yellow;
      regular4 = c.blue; regular5 = "b0a0b0"; regular6 = "9cb8b4"; regular7 = c.white;
      bright0 = c.muted; bright1 = c.redLight; bright2 = "c0d0a8"; bright3 = "e4d0a0";
      bright4 = "b8c8d8"; bright5 = "c8b8c8"; bright6 = "b8d0cc"; bright7 = "ffffff";
      selection-background = c.border; selection-foreground = c.white;
    };
  };

  wayland.windowManager.sway = {
    config = {
      output."*".bg = "${c.black} solid_color";
      colors = {
        focused = frame c.red c.panel c.white;
        focusedInactive = frame c.border c.panel c.white;
        unfocused = frame c.graphite c.panel c.muted;
        urgent = frame c.red c.red c.white;
      };
      menu = force "wmenu-run -N '${c.panel}' -n '${c.white}' -S '${c.red}' -s '${c.white}'";
    };
    # Existing config explicitly removes borders; restore a thin focus indicator.
    extraConfig = lib.mkAfter ''
      default_border pixel 2
      default_floating_border pixel 2
    '';
  };

  home.file."obsidian/.obsidian/themes/ThinkPad/manifest.json".text = builtins.toJSON {
    name = "ThinkPad"; version = "1.0.0"; minAppVersion = "1.0.0"; author = "fast";
  };
  home.file."obsidian/.obsidian/themes/ThinkPad/theme.css".text = ''
    /* Sapper-inspired: matte black, graphite, warm white, TrackPoint red. */
    .theme-dark {
      --background-primary: ${c.black};
      --background-primary-alt: ${c.panel};
      --background-secondary: ${c.panel};
      --background-secondary-alt: ${c.black};
      --background-modifier-border: ${c.graphite};
      --background-modifier-border-hover: ${c.border};
      --background-modifier-border-focus: ${c.red};
      --background-modifier-hover: ${c.graphite};
      --text-normal: ${c.white}; --text-muted: ${c.muted}; --text-faint: ${c.muted};
      --color-accent: ${c.red}; --color-accent-1: ${c.red}; --color-accent-2: ${c.redLight};
      --accent-h: 356; --accent-s: 77%; --accent-l: 52%;
      --interactive-accent: ${c.red}; --interactive-accent-hover: ${c.redLight};
      --text-on-accent: #ffffff;
      --text-accent: ${c.redLight}; --text-accent-hover: ${c.white};
      --text-selection: #453034;
      --link-color: ${c.redLight}; --link-color-hover: ${c.white};
      --link-external-color: ${c.redLight};
      --tag-color: ${c.white}; --tag-background: ${c.graphite};
      --code-background: ${c.panel}; --code-normal: ${c.white};
      --code-comment: ${c.muted}; --code-keyword: ${c.redLight};
      --code-string: ${c.green}; --code-value: ${c.yellow};
      --h1-color: ${c.white}; --h2-color: ${c.white}; --h3-color: ${c.white};
      --graph-node: ${c.muted}; --graph-node-focused: ${c.red}; --graph-line: ${c.border};
      --radius-s: 2px; --radius-m: 3px; --radius-l: 4px;
      --input-radius: 3px; --tab-radius-active: 3px;
    }
    .theme-dark .workspace-tab-header.is-active { box-shadow: inset 0 2px ${c.red}; }
    .theme-dark .nav-file-title.is-active { color: ${c.white}; background: ${c.graphite}; }
  '';
}
