# Shared Sapper palette for source files and RSS articles.
{ palette }:
{ lib, pkgs, ... }:
let
  c = palette;
  theme = pkgs.writeText "Sapper.tmTheme" ''
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0"><dict>
      <key>name</key><string>Sapper</string>
      <key>settings</key><array>
        <dict><key>settings</key><dict>
          <key>foreground</key><string>${c.white}</string>
          <key>background</key><string>${c.black}</string>
          <key>caret</key><string>${c.redLight}</string>
          <key>selection</key><string>${c.border}</string>
          <key>gutter</key><string>${c.panel}</string>
          <key>gutterForeground</key><string>${c.muted}</string>
        </dict></dict>
        <dict><key>scope</key><string>markup.heading, entity.name.section</string>
          <key>settings</key><dict><key>foreground</key><string>${c.redLight}</string><key>fontStyle</key><string>bold</string></dict></dict>
        <dict><key>scope</key><string>markup.bold</string>
          <key>settings</key><dict><key>foreground</key><string>${c.white}</string><key>fontStyle</key><string>bold</string></dict></dict>
        <dict><key>scope</key><string>markup.italic</string>
          <key>settings</key><dict><key>fontStyle</key><string>italic</string></dict></dict>
        <dict><key>scope</key><string>markup.underline.link, markup.underline.link.markdown</string>
          <key>settings</key><dict><key>foreground</key><string>${c.redLight}</string><key>fontStyle</key><string>underline</string></dict></dict>
        <dict><key>scope</key><string>markup.quote, comment, punctuation.definition.markdown</string>
          <key>settings</key><dict><key>foreground</key><string>${c.muted}</string></dict></dict>
        <dict><key>scope</key><string>markup.raw, string</string>
          <key>settings</key><dict><key>foreground</key><string>${c.green}</string></dict></dict>
        <dict><key>scope</key><string>keyword, storage, invalid, markup.deleted</string>
          <key>settings</key><dict><key>foreground</key><string>${c.redLight}</string></dict></dict>
        <dict><key>scope</key><string>constant, markup.changed</string>
          <key>settings</key><dict><key>foreground</key><string>${c.yellow}</string></dict></dict>
        <dict><key>scope</key><string>entity.name.type, support.type</string>
          <key>settings</key><dict><key>foreground</key><string>${c.blue}</string></dict></dict>
      </array>
    </dict></plist>
  '';
in {
  programs.bat = {
    config.theme = lib.mkForce "Sapper";
    themes.Sapper.src = theme;
  };
  # Remove the old alias's hard-coded Catppuccin override.
  programs.zsh.shellAliases.bat = lib.mkForce "bat";
}
