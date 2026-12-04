{ config, lib, pkgs, ... }:

let
  stateDir = "${config.xdg.dataHome}/open-webui";
  image = "localhost/open-webui-slim:core2-numpy-2.3.5";
  # NumPy >= 2.4 requires x86-64-v2, which the Core 2 Duo lacks.
  containerfile = ./open-webui.Containerfile;
  podman = "${pkgs.podman}/bin/podman";
  start = pkgs.writeShellScript "open-webui-start" ''
    exec ${podman} run --rm --replace \
      --name open-webui \
      --userns=keep-id \
      --publish 127.0.0.1:8080:8080 \
      --volume ${lib.escapeShellArg "${stateDir}/data:/app/backend/data"} \
      --env-file ${lib.escapeShellArg "${config.xdg.configHome}/open-webui/database.env"} \
      --env WEBUI_SECRET_KEY_FILE=/app/backend/data/.webui_secret_key \
      --env WEBUI_URL=http://127.0.0.1:8080 \
      --env OLLAMA_BASE_URL=http://192.168.10.12:11434 \
      --env OLLAMA_BASE_URLS=http://192.168.10.12:11434 \
      --env SCARF_NO_ANALYTICS=True \
      --env DO_NOT_TRACK=True \
      --env ANONYMIZED_TELEMETRY=False \
      ${image}
  '';
in
{
  home.packages = [ pkgs.podman ];

  systemd.user.services.open-webui = {
    Unit = {
      Description = "Open WebUI (Slim, Podman)";
      After = [ "network-online.target" ];
      Wants = [ "network-online.target" ];
    };

    Service = {
      ExecStartPre = [
        "${pkgs.coreutils}/bin/mkdir -p ${lib.escapeShellArg "${stateDir}/data"}"
        "${podman} build --tag ${image} --file ${containerfile} ${pkgs.emptyDirectory}"
      ];
      ExecStart = "${start}";
      ExecStop = "${podman} stop --ignore --time 10 open-webui";
      TimeoutStartSec = 900;
      TimeoutStopSec = 30;
      Restart = "on-failure";
      RestartSec = 5;
      UMask = "0077";
    };

    Install.WantedBy = [ "default.target" ];
  };
}
