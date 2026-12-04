set -euo pipefail
export RESTIC_REPOSITORY=sftp:tc2:Backup/music-restic
export RESTIC_PASSWORD_FILE="$HOME/.config/music-backup/password"
export RESTIC_SFTP_COMMAND='ssh -oBatchMode=yes -oConnectTimeout=10 -oServerAliveInterval=15 -oServerAliveCountMax=3 tc2 -s sftp'
mkdir -p "$HOME/.local/state/music-backup"
exec 9>"$HOME/.local/state/music-backup/lock"
flock -n 9 || exit 0
case "${1:-backup}" in
  backup)
    test -d "$HOME/Music"
    restic backup "$HOME/Music" --tag music
    date -Is > "$HOME/.local/state/music-backup/last-success"
    restic forget --tag music --keep-hourly 24 --keep-daily 30 --keep-weekly 12 --keep-monthly 12
    ;;
  prune) restic prune ;;
  check) restic check ;;
  *) restic "$@" ;;
esac
