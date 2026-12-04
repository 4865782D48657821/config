{ config, pkgs, ... }:
{
  programs.newsboat = {
    enable = true;
    autoReload = true;
    reloadTime = 30;
    reloadThreads = 3;
    browser = "\"${pkgs.firefox}/bin/firefox %u\"";

    # Edit subscriptions here; Home Manager generates the Newsboat urls file.
    urls = [
      {
        url = "https://www.heise.de/rss/heise-atom.xml";
        title = "heise online";
        tags = [ "Technik" ];
      }
      {
        url = "https://www.tagesschau.de/infoservices/alle-meldungen-100~rss2.xml";
        title = "tagesschau";
        tags = [ "Nachrichten" ];
      }
      {
        url = "https://nixos.org/blog/announcements-rss.xml";
        title = "NixOS Blog";
        tags = [ "NixOS" ];
      }
    ];

    extraConfig = ''
      # ANSI red/white use the shared ThinkPad palette configured in Foot.
      color background default default
      color listnormal color8 default
      color listnormal_unread white default bold
      color listfocus white red bold
      color listfocus_unread white red bold
      color title white black bold
      color info color8 black
      color hint-key red black bold
      color hint-keys-delimiter color8 black
      color hint-separator color8 black
      color hint-description white black
      color article default default
      highlight article "https?://[^ ]+" red default underline

      text-width 90
      show-read-feeds yes
      show-read-articles yes
      article-sort-order date-desc
      datetime-format "%d.%m.%Y %H:%M"
      feedlist-title-format " RSS | ThinkPad | %u ungelesen / %t Feeds "
      articlelist-title-format " %T | %u ungelesen / %t Artikel "

      bind-key j down
      bind-key k up
      bind-key h quit
      bind-key l open
      bind-key o open-in-browser
      bind-key n next-unread
      bind-key p prev-unread
      bind-key r reload
      bind-key R reload-all
    '';
  };

  wayland.windowManager.sway.config = {
    keybindings."${config.wayland.windowManager.sway.config.modifier}+n" =
      "exec ${pkgs.foot}/bin/foot --app-id=newsboat ${pkgs.newsboat}/bin/newsboat";
    window.commands = [
      { criteria.app_id = "^newsboat$"; command = "fullscreen enable"; }
    ];
  };
}
