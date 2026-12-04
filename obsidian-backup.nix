{ pkgs, ... }:
let
  backup = pkgs.writeShellApplication {
    name = "obsidian-backup";
    runtimeInputs = [ pkgs.restic pkgs.openssh pkgs.util-linux pkgs.coreutils ];
    text = builtins.readFile ./obsidian-backup.sh;
  };
  service = mode: {
    Unit.Description = "Obsidian ${mode}";
    Service = {
      Type = "oneshot";
      ExecStart = "${backup}/bin/obsidian-backup ${mode}";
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
  systemd.user.services.obsidian-backup = service "backup";
  systemd.user.services.obsidian-prune = service "prune";
  systemd.user.services.obsidian-check = service "check";
  systemd.user.timers.obsidian-backup = {
    Timer = { OnCalendar = "hourly"; OnBootSec = "5min"; Persistent = true; };
    Install.WantedBy = [ "timers.target" ];
  };
  systemd.user.timers.obsidian-prune = timer "weekly";
  systemd.user.timers.obsidian-check = timer "monthly";
}
