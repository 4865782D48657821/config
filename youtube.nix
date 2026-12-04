{ config, pkgs, ... }:

{
  programs.mpv = {
    enable = true;
    config = {
      msg-level = "ffmpeg=error";
      # Fallback-Kette: Erst 720p H.264, wenn nicht verfügbar, nimm das beste verfügbare 720p oder generelle H.264
      #ytdl-format = "bestvideo[height<=?720][vcodec^=avc1]+bestaudio/best[height<=?720]/best[height<=?720]/best";
      ytdl-format = "bestvideo+bestaudio/best";

      # Robuster Fallback: Versucht das beste HD-Video/Audio, weicht aber automatisch auf 
      # stabilere Formate aus, statt mit einem Fehler abzubrechen.
      #ytdl-format = "bestvideo[height<=?1080][vcodec^=avc1]+bestaudio/bestvideo[height<=?1080]+bestaudio/best[height<=?1080]/best";


      # Hardware-Dekodierung komplett deaktivieren, um Vulkan-/CUDA-Fehler zu stoppen
      hwdec = "no";
      vo = "x11";

      # CPU-Entlastung: Statt lanczos oder bicubic direkt bilinear
      sws-scaler = "fast-bilinear";
      profile = "sw-fast"; # Schnelleres Software-Rendering für den alten Prozessor
      vd-lavc-skiploopfilter = "nonref"; # Überspringt bei Bedarf unkritische Filter im H.264-Stream
      vd-lavc-framedrop = "nonref";
      cache = "yes"; # Ausreichend Puffer, damit yt-dlp flüssig nachlädt
      demuxer-max-bytes = "150M";

      ytdl-raw-options = "extractor-args=youtube:player_client=android";
    };
  };


  programs.yt-dlp = {
    enable = true;
  };

  home.packages = with pkgs; [
    ytfzf
    ffmpeg
    deno
  ];

  # Manuelle Audio-Umschaltung per Taste 'a'
  xdg.configFile."mpv/input.conf".text = ''
    a cycle video
  '';

  xdg.configFile."ytfzf/conf.sh".text = ''
    YTFZF_PLAYER="mpv"
    INVIDIOUS_INSTANCE="https://invidious.tiekoetter.com"
  '';
}

