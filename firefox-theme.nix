# Use the shared ThinkPad palette in the existing Firefox profile.
{ palette }:
{ ... }:
let
  c = palette;
  profile = ".config/mozilla/firefox/gixtrqcg.default-1772741588077";
in {
  home.file."${profile}/user.js".text = ''
    // Enable the declarative browser chrome stylesheet.
    user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
    user_pref("browser.theme.toolbar-theme", 0);
    // Enable hardware WebRender on the Radeon; blocked by Mozilla bug 1673939
    // (possible text corruption on long pages). Tested with DRI_PRIME=1.
    user_pref("gfx.webrender.all", true);
  '';

  home.file."${profile}/chrome/userChrome.css".text = ''
    /* Preserve the existing minimal browser layout. */
    #TabsToolbar { visibility: collapse !important; }
    #PersonalToolbar, #toolbar-menubar { display: none !important; }
    #nav-bar { border: none !important; }

    :root {
      color-scheme: dark !important;
      --lwt-accent-color: ${c.black} !important;
      --lwt-text-color: ${c.white} !important;
      --lwt-toolbar-field-background-color: ${c.panel} !important;
      --lwt-toolbar-field-color: ${c.white} !important;
      --lwt-toolbar-field-focus-background-color: ${c.panel} !important;
      --lwt-toolbar-field-focus-color: ${c.white} !important;
      --lwt-toolbar-field-border-color: ${c.border} !important;
      --lwt-toolbar-field-focus-border-color: ${c.red} !important;
      --toolbar-bgcolor: ${c.black} !important;
      --toolbar-color: ${c.white} !important;
      --toolbar-field-background-color: ${c.panel} !important;
      --toolbar-field-color: ${c.white} !important;
      --toolbar-field-focus-background-color: ${c.panel} !important;
      --toolbar-field-focus-color: ${c.white} !important;
      --toolbarbutton-hover-background: ${c.graphite} !important;
      --toolbarbutton-active-background: ${c.border} !important;
      --toolbarseparator-color: ${c.border} !important;
      --chrome-content-separator-color: ${c.graphite} !important;
      --sidebar-background-color: ${c.panel} !important;
      --sidebar-text-color: ${c.white} !important;
      --sidebar-border-color: ${c.graphite} !important;
      --tab-selected-bgcolor: ${c.graphite} !important;
      --tab-selected-textcolor: ${c.white} !important;
      --tab-line-color: ${c.red} !important;
      --focus-outline-color: ${c.red} !important;
      --color-accent-primary: ${c.redLight} !important;
      --color-accent-primary-hover: ${c.white} !important;
    }
    #navigator-toolbox, #nav-bar, #browser, #sidebar-main {
      background-color: ${c.black} !important;
      color: ${c.white} !important;
    }
    #urlbar-background, #searchbar {
      background: ${c.panel} !important;
      border-color: ${c.border} !important;
      border-radius: 3px !important;
    }
    #urlbar[focused] > #urlbar-background {
      border-color: ${c.red} !important;
      box-shadow: 0 0 0 1px ${c.red} !important;
    }
    #urlbar-input, #searchbar { color: ${c.white} !important; }
    .urlbarView-row[selected] .urlbarView-row-inner {
      background-color: ${c.graphite} !important;
      color: ${c.white} !important;
    }
    .urlbarView-url { color: ${c.redLight} !important; }
    panel, menupopup {
      --panel-background: ${c.panel} !important;
      --panel-color: ${c.white} !important;
      --panel-border-color: ${c.border} !important;
      --panel-item-hover-bgcolor: ${c.graphite} !important;
      --panel-item-active-bgcolor: ${c.border} !important;
      --arrowpanel-background: ${c.panel} !important;
      --arrowpanel-color: ${c.white} !important;
      --arrowpanel-border-color: ${c.border} !important;
    }
    .tabbrowser-tab[selected] .tab-background {
      box-shadow: inset 0 2px ${c.red} !important;
    }
    #sidebar-box, #sidebar-header {
      background-color: ${c.panel} !important;
      color: ${c.white} !important;
      border-color: ${c.graphite} !important;
    }
  '';
}
