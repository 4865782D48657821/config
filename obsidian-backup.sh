set -euo pipefail
export RESTIC_REPOSITORY=sftp:tc2:Backup/obsidian-restic
export RESTIC_PASSWORD_FILE="$HOME/.config/obsidian-backup/password"
export RESTIC_SFTP_COMMAND='ssh -oBatchMode=yes -oConnectTimeout=10 -oServerAliveInterval=15 -oServerAliveCountMax=3 tc2 -s sftp'
mkdir -p "$HOME/.local/state/obsidian-backup"
exec 9>"$HOME/.local/state/obsidian-backup/lock"
flock -n 9 || exit 0
case "${1:-backup}" in
  backup)
    test -d "$HOME/obsidian/.obsidian"
    restic backup "$HOME/obsidian" --tag obsidian
    date -Is > "$HOME/.local/state/obsidian-backup/last-success"
    restic forget --tag obsidian --keep-hourly 24 --keep-daily 30 --keep-weekly 12 --keep-monthly 12
    ;;
  prune) restic prune ;;
  check) restic check ;;
  *) restic "$@" ;;
esac
