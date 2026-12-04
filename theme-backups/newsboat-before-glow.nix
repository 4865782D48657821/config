{ config, pkgs, ... }:
let
  fulltextReader = pkgs.writeShellApplication {
    name = "newsboat-fulltext";
    runtimeInputs = with pkgs; [ curl rdrview pandoc bat coreutils less ];
    text = ''
      article_url="''${1:-}"
      case "$article_url" in
        http://*|https://*) ;;
        *) printf 'Bitte eine HTTP- oder HTTPS-Artikeladresse angeben.\n' >&2; exit 1 ;;
      esac

      article_tmp=$(mktemp -d -t newsboat-fulltext.XXXXXXXX)
      trap 'rm -rf -- "$article_tmp"' EXIT

      show_article() {
        if [[ -t 1 ]]; then
          LESSHISTFILE=- bat --theme=Sapper --language=Markdown --style=plain \
            --color=always --wrap=auto --terminal-width=94 --paging=always \
            --pager "less -R -i -P 'Volltext | j/k: scrollen | /: suchen | q: zurueck zu Newsboat'" \
            "$article_tmp/view.txt"
        else
          cat "$article_tmp/view.txt"
        fi
      }

      printf '# Volltext\n\nQuelle: <%s>\n\n' "$article_url" > "$article_tmp/view.txt"
      if ! curl --fail --location --silent --show-error --compressed \
        --connect-timeout 10 --max-time 45 --max-filesize 15728640 \
        --proto '=http,https' --proto-redir '=http,https' \
        --output "$article_tmp/page.html" -- "$article_url" 2> "$article_tmp/error.txt"; then
        printf 'Der Artikel konnte nicht geladen werden.\n\n' >> "$article_tmp/view.txt"
        cat "$article_tmp/error.txt" >> "$article_tmp/view.txt"
        show_article
        exit 1
      fi

      if ! rdrview -H -u "$article_url" -T title,byline,body \
        < "$article_tmp/page.html" > "$article_tmp/article.html" 2> "$article_tmp/error.txt"; then
        printf 'Kein Lesetext erkannt. Die Seite erfordert eventuell JavaScript oder eine Anmeldung.\n\n' >> "$article_tmp/view.txt"
        cat "$article_tmp/error.txt" >> "$article_tmp/view.txt"
        show_article
        exit 1
      fi

      pandoc --from=html --to=gfm --wrap=auto --columns=90 \
        "$article_tmp/article.html" >> "$article_tmp/view.txt"
      show_article
    '';
  };
in
{
  programs.newsboat = {
    enable = true;
    autoReload = true;
    reloadTime = 30;
    reloadThreads = 3;
    browser = "\"${fulltextReader}/bin/newsboat-fulltext %u\"";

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
      # o fetches the readable article into a terminal pager; ,b opens Firefox.
      macro b set browser "${pkgs.firefox}/bin/firefox %u"; open-in-browser; set browser "${fulltextReader}/bin/newsboat-fulltext %u"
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
