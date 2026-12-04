# Apply the ThinkPad theme to the existing profile, keeping accounts intact.
{ ... }:
let
  profile = ".thunderbird/2lszrfei.default";
in {
  home.file."${profile}/user.js".text = ''
    user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
    user_pref("ui.systemUsesDarkTheme", 1);
  '';
  home.file."${profile}/chrome/userChrome.css".source = ./thunderbird-thinkpad.css;
  home.file."${profile}/chrome/userContent.css".text = ''
    @-moz-document url("about:3pane"), url("about:message"), url-prefix("about:addressbook"), url-prefix("about:preferences") {
      ${builtins.readFile ./thunderbird-thinkpad.css}
    }
    /* Only the chat transcript; never match mail or arbitrary web content. */
    @-moz-document url("chrome://chat/content/conv.html") {
      ${builtins.readFile ./thunderbird-chat.css}
    }
  '';
}
