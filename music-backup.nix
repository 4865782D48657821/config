{ pkgs, ... }:
let
  backup = pkgs.writeShellApplication {
    name = "music-backup";
    runtimeInputs = [ pkgs.restic pkgs.openssh pkgs.util-linux pkgs.coreutils ];
    text = builtins.readFile ./music-backup.sh;
  };
  service = mode: {
    Unit.Description = "Music ${mode}";
    Service = {
      Type = "oneshot";
      ExecStart = "${backup}/bin/music-backup ${mode}";
      TimeoutStartSec = "2h";
      UMask = "0077";
    };
  };
  timer = calendar: {
    Timer = { OnCalendar = calendar; Persistent = true; };
    Install.WantedBy = [ "timers.target" ];
  };
in {
  home.packages = [ backup pkgs.restic ];
  systemd.user.services.music-backup = service "backup";
  systemd.user.services.music-prune = service "prune";
  systemd.user.services.music-check = service "check";
  systemd.user.timers.music-backup = {
    Timer = { OnCalendar = "hourly"; OnBootSec = "5min"; Persistent = true; };
    Install.WantedBy = [ "timers.target" ];
  };
  systemd.user.timers.music-prune = timer "weekly";
  systemd.user.timers.music-check = timer "monthly";
}
