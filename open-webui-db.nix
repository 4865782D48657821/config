# Import this module in tc2's home.nix, not on the ThinkPad.
{ config, lib, pkgs, ... }:

let
  podman = "${pkgs.podman}/bin/podman";
  passwordFile = "${config.xdg.configHome}/open-webui-db/password";
  initSql = pkgs.writeText "open-webui-db-init.sql" ''
    CREATE EXTENSION IF NOT EXISTS vector;
  '';
  start = pkgs.writeShellScript "open-webui-db-start" ''
    exec ${podman} run --rm --replace \
      --name open-webui-db \
      --publish 192.168.10.12:5432:5432 \
      --volume open-webui-pg17-data:/var/lib/postgresql/data \
      --volume ${lib.escapeShellArg "${passwordFile}:/run/secrets/db-password:ro"} \
      --volume ${initSql}:/docker-entrypoint-initdb.d/10-vector.sql:ro \
      --env POSTGRES_DB=openwebui \
      --env POSTGRES_USER=openwebui \
      --env POSTGRES_PASSWORD_FILE=/run/secrets/db-password \
      --env POSTGRES_HOST_AUTH_METHOD=scram-sha-256 \
      docker.io/pgvector/pgvector:0.8.7-pg17-bookworm
  '';
in
{
  home.packages = [ pkgs.podman ];

  systemd.user.services.open-webui-db = {
    Unit = {
      Description = "Open WebUI vector database (PostgreSQL 17 + pgvector)";
      ConditionPathExists = passwordFile;
    };
    Service = {
      # NixOS provides privileged UID/GID mapping helpers here.
      Environment = [ "PATH=/run/wrappers/bin:/run/current-system/sw/bin:${lib.makeBinPath [ pkgs.podman pkgs.coreutils ]}" ];
      ExecStart = "${start}";
      ExecStop = "${podman} stop --ignore --time 30 open-webui-db";
      Restart = "on-failure";
      RestartSec = 10;
      TimeoutStopSec = 60;
      UMask = "0077";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
