# NixOS & Home Manager · ThinkPad Config

Meine persönliche NixOS- und Home-Manager-Konfiguration für einen schlanken Sway-Desktop und einen Terminal-orientierten Workflow. Die Gestaltung ist von ThinkPad und Richard Sapper inspiriert: mattes Schwarz, Graphit, warmes Weiß und TrackPoint-Rot.

Die Konfiguration verbindet lokale Anwendungen mit Diensten auf dem Heimserver `tc2`: Ollama für KI-Funktionen, PostgreSQL/pgvector für die Dokumentensuche und Restic-Backups über SSH.

## Überblick

| Bereich | Werkzeuge und Konfiguration |
| --- | --- |
| Desktop | Sway unter Wayland, Foot, wmenu, deutsches Tastaturlayout |
| Shell | Zsh, Oh My Zsh mit Git-Plugin, Starship, Autovervollständigung und Syntaxhervorhebung |
| Terminal | Zellij mit kompaktem Layout und eigenen Tastenkürzeln |
| Entwicklung | Helix als Standardeditor, Nix-Formatierung, optionale KI-Anbindung über SSH |
| CLI | eza, bat, fd, ripgrep, GitHub CLI, Glow und btop |
| Anwendungen | Firefox, Thunderbird, Obsidian und KeePassXC |
| Nachrichten | Newsboat mit Feeds und einem Volltextleser aus curl, rdrview, Pandoc und Glow |
| Medien | mpv, yt-dlp und ytfzf mit Software-Rendering für ältere Hardware |
| KI | Open WebUI als rootless Podman-Container mit entferntem Ollama |
| Backups | Restic für Musik und Obsidian, gesteuert durch systemd-User-Timer |

## Aufbau

[`home.nix`](home.nix) ist der Einstiegspunkt für Home Manager. Dort werden die aktiven Module importiert sowie Benutzer, Pakete und Sitzungspfade festgelegt.

## Vorschau
<img width="1680" height="1050" alt="screenshot-2026-12-04_19-33-19-519738529" src="https://github.com/user-attachments/assets/180b89e7-e946-466a-869f-2dd6b5a63423" />

<img width="1680" height="1050" alt="screenshot-2026-12-04_19-36-52-436196206" src="https://github.com/user-attachments/assets/2798ca99-2833-4007-9b2c-76e911dfafa7" />
<img width="1680" height="1050" alt="screenshot-2026-12-04_19-39-28-316652940" src="https://github.com/user-attachments/assets/2bd2b5b6-fddb-4551-8947-f32890ec0b18" />

| Datei | Aufgabe |
| --- | --- |
| [`tca.configuration.nix`](tca.configuration.nix) | Rechnerspezifische NixOS-Konfiguration mit Home-Manager-Integration, Netzwerk, Sway und Podman |
| [`thinkpad.nix`](thinkpad.nix) | Zentrale Farbpalette und Theme-Anpassungen für Helix, Zellij, Starship, Foot, Sway und Obsidian |
| [`firefox-theme.nix`](firefox-theme.nix), [`bat-theme.nix`](bat-theme.nix), [`glow-theme.nix`](glow-theme.nix) | Von `thinkpad.nix` eingebundene Anwendungsthemes |
| [`firefox-performance.nix`](firefox-performance.nix) | Firefox-Wrapper mit `DRI_PRIME=1` zur GPU-Auswahl |
| [`thunderbird-theme.nix`](thunderbird-theme.nix) | Theme für ein vorhandenes Thunderbird-Profil über die mitgelieferten CSS-Dateien |
| [`sway.nix`](sway.nix) | Fensterverwaltung, Tastenkürzel, Eingabegeräte und Desktop-Werkzeuge |
| [`zsh.nix`](zsh.nix), [`starship.nix`](starship.nix) | Shell, Aliase, Hilfsfunktionen und Prompt |
| [`zellij.nix`](zellij.nix), [`helix.nix`](helix.nix), [`btop.nix`](btop.nix) | Terminal-Multiplexer, Editor und Systemmonitor |
| [`newsboat.nix`](newsboat.nix) | Feed-Abonnements und Volltextanzeige im Terminal |
| [`youtube.nix`](youtube.nix) | mpv, yt-dlp und ytfzf |
| [`music-backup.nix`](music-backup.nix), [`obsidian-backup.nix`](obsidian-backup.nix) | Backup-Befehle, Dienste und Timer; die Logik steht in den zugehörigen `.sh`-Dateien |
| [`open-webui.nix`](open-webui.nix), [`open-webui.Containerfile`](open-webui.Containerfile) | Lokaler WebUI-Dienst und dessen Container-Image |
| [`open-webui-db.nix`](open-webui-db.nix) | Separates Datenbankmodul für `tc2`; nicht in `home.nix` importiert |
| [`modules/local-reader.nix`](modules/local-reader.nix) | Optionales Modul für Python und Piper TTS; nicht in `home.nix` importiert |
| [`theme-backups/`](theme-backups/) | Frühere Konfigurationsstände; nicht Teil der aktiven Imports |

Einige Basismodule enthalten noch Catppuccin-Einstellungen. Die zentralen ThinkPad-Anpassungen überschreiben viele davon mit `lib.mkForce`; der Zsh-Alias für `bat` wählt weiterhin ausdrücklich Catppuccin Frappe.

## Einrichtung

Das Repository enthält keine `flake.nix` und keinen Lockfile. Nixpkgs und Home Manager werden durch die jeweilige Umgebung bestimmt; `tca.configuration.nix` bezieht Home Manager derzeit vom `master`-Branch. Für reproduzierbare Versionsstände müssten diese Quellen zusätzlich fixiert werden.

### 1. Repository klonen

```bash
git clone https://github.com/4865782D48657821/config.git ~/config
cd ~/config
```

### 2. Rechnerabhängige Werte anpassen

Vor dem ersten Aktivieren sollten diese Einstellungen zur eigenen Umgebung passen:

- **Benutzer und Pfade:** `home.username`, `home.homeDirectory` und der versionsgebundene Codex-Pfad in `home.nix`; außerdem der absolute Home-Manager-Import in `tca.configuration.nix`.
- **System und Hardware:** Bootlaufwerk, Netzwerkinterface, IP-Adressen und Benutzergruppen in `tca.configuration.nix`. Die dort importierte `hardware-configuration.nix` wird auf dem Zielrechner erzeugt und ist nicht im Repository enthalten.
- **Desktop:** GPU-Auswahl in `firefox-performance.nix` und die Verfügbarkeit der in `sway.nix` genannten Schrift `FiraCode Nerd Font`.
- **Thunderbird:** Den Profilpfad `.thunderbird/2lszrfei.default` in `thunderbird-theme.nix` durch das eigene Profil ersetzen.
- **Remote-Dienste:** SSH-Ziel `tc2`, Serveradresse `192.168.10.12`, Backup-Ziele und die Helix-KI-Anbindung anpassen.
- **Persönliche Helfer:** Einige Shell-Aliase setzen eigene Skripte unter `~/bin` oder im aktuellen Verzeichnis voraus. Diese Skripte sind nicht enthalten.

Nicht benötigte Module können aus der Importliste in `home.nix` entfernt werden. Besonders Backups und Open WebUI benötigen zusätzliche Einrichtung, bevor ihre Dienste erfolgreich laufen.

### 3. Konfiguration prüfen und aktivieren

Bei einer vorhandenen eigenständigen Home-Manager-Installation:

```bash
home-manager build -f ./home.nix
home-manager switch -f ./home.nix
```

Für die NixOS-Integration dient `tca.configuration.nix` als Vorlage für die Systemkonfiguration. Nach dem Einbinden und Anpassen unter `/etc/nixos`:

```bash
sudo nixos-rebuild build
sudo nixos-rebuild switch
```

Die NixOS-Variante richtet zusätzlich systemweite Voraussetzungen wie Sway, Zsh und Podman ein. Ein eigenständiger Home-Manager-Switch setzt entsprechende Systemkonfiguration voraus. `home.stateVersion` und `system.stateVersion` stehen auf `25.11`; sie dokumentieren den ursprünglichen Kompatibilitätsstand und werden nicht bei jedem Paketupdate angehoben.

## Bedienung

In Sway bezeichnet `Super` die Mod4- beziehungsweise Windows-Taste.

| Tastenkürzel | Aktion |
| --- | --- |
| `Super` + `Enter` | Foot öffnen |
| `Super` + `d` | Programmstarter öffnen |
| `Super` + `o` | Obsidian öffnen |
| `Super` + `Shift` + `b` | Firefox öffnen |
| `Super` + `Shift` + `t` | Thunderbird öffnen |
| `Super` + `h/j/k/l` oder Pfeiltasten | Fokus wechseln |
| `Super` + `Shift` + Pfeiltasten | Fenster verschieben |
| `Super` + `1`–`9`, `0` | Arbeitsfläche 1–10 öffnen |
| `Super` + `Shift` + `1`–`9`, `0` | Fenster auf eine Arbeitsfläche verschieben |
| `Super` + `f` | Vollbild umschalten |
| `Super` + `Shift` + `Leertaste` | Schwebendes Fenster umschalten |
| `Super` + `Shift` + `q` | Fenster schließen |
| `Super` + `Shift` + `c` | Sway-Konfiguration neu laden |
| `Super` + `Shift` + `e` | Abfrage zum Beenden der Sitzung öffnen |
| `Druck` | Screenshot mit Zeitstempel im Home-Verzeichnis speichern |

Firefox und Obsidian starten durch Fensterregeln im Vollbild. Eine Sway-Leiste ist nicht konfiguriert.

In der Shell zeigt `l` eine ausführliche Dateiliste und `tree` einen Verzeichnisbaum mit zwei Ebenen. `worktext NAME` öffnet `notes/NAME.md` in Helix und `pdf/NAME.pdf` in Firefox; `readtext NAME` zeigt die Notiz mit bat und öffnet das PDF. Beide Funktionen arbeiten relativ zum aktuellen Verzeichnis.

## Backups mit Restic

| Quelle | Repository | Passwortdatei |
| --- | --- | --- |
| `~/Music` | `sftp:tc2:Backup/music-restic` | `~/.config/music-backup/password` |
| `~/obsidian` | `sftp:tc2:Backup/obsidian-restic` | `~/.config/obsidian-backup/password` |

Voraussetzung ist ein per SSH ohne interaktive Passwortabfrage erreichbarer Host `tc2`, etwa über einen lokalen Eintrag in `~/.ssh/config`. Beide Passwortdateien müssen lokal angelegt und geschützt werden, beispielsweise mit Dateimodus `0600`. Sie gehören nicht ins Repository.

Neue, noch leere Repositories einmalig initialisieren:

```bash
music-backup init
obsidian-backup init
```

Die User-Timer sichern stündlich und zusätzlich fünf Minuten nach dem Start des User-Managers. Wöchentlich läuft `prune`, monatlich `check`; verpasste Kalendertermine werden nachgeholt. Die Aufbewahrung umfasst 24 stündliche, 30 tägliche, 12 wöchentliche und 12 monatliche Snapshots. Für Obsidian muss `~/obsidian/.obsidian` vorhanden sein.

```bash
# Backup manuell ausführen
systemctl --user start music-backup.service obsidian-backup.service

# Timer und Protokolle prüfen
systemctl --user list-timers --all
journalctl --user -u music-backup.service -u obsidian-backup.service

# Snapshots ansehen und bei Bedarf in ein separates Verzeichnis wiederherstellen
obsidian-backup snapshots
obsidian-backup restore latest --target ~/restore-obsidian
```

Die Wrapper reichen weitere Argumente an Restic durch. Den Zeitpunkt des letzten erfolgreichen Backups speichern sie unter `~/.local/state/{music-backup,obsidian-backup}/last-success`.

## Open WebUI

[`open-webui.nix`](open-webui.nix) betreibt Open WebUI als rootless Podman-Container unter **<http://127.0.0.1:8080>**. Ollama wird auf `http://192.168.10.12:11434` erwartet.

Das Slim-Basisimage ist per Digest fixiert. Das abgeleitete Image setzt NumPy auf `2.3.5`, um die vorgesehene Core-2-Duo-Hardware zu unterstützen. Vor jedem Dienststart wird das Image gebaut; unveränderte Schritte nutzen den Build-Cache.

Vor dem Start muss `~/.config/open-webui/database.env` vorhanden sein. Sie enthält `PGVECTOR_DB_URL` und die Einstellungen für externe Embeddings. Die Datei enthält Zugangsdaten, benötigt Dateimodus `0600` und gehört nicht ins Repository. Die genaue Belegung richtet sich nach dem verwendeten Datenbank- und Embedding-Dienst.

```bash
systemctl --user enable --now open-webui.service
systemctl --user status open-webui.service
journalctl --user -u open-webui.service -f
```

Beim ersten Aufruf ein Konto anlegen und die Modellanbieter in den Admin-Einstellungen konfigurieren. Die persistenten Containerdaten liegen standardmäßig unter `~/.local/share/open-webui/data`.

Für die Dokumentensuche mit dem Slim-Image werden externe Embeddings und PostgreSQL/pgvector benötigt; für PDF- und Office-Dateien zusätzlich ein externer Extractor. Das separate Modul `open-webui-db.nix` ist für den Server `tc2` vorgesehen. Es erwartet dort `~/.config/open-webui-db/password`, veröffentlicht PostgreSQL auf `192.168.10.12:5432` und speichert die Daten im Podman-Volume `open-webui-pg17-data`.

Für Image-Updates den Basisimage-Digest im Containerfile anpassen, die Konfiguration anwenden und den Dienst neu starten:

```bash
systemctl --user restart open-webui.service
```

## Änderungen pflegen

Anwendungen werden in ihren jeweiligen Modulen konfiguriert, gemeinsame Farben in `thinkpad.nix`. Feed-Abonnements stehen in `newsboat.nix`; das Obsidian-Theme wird unter `~/obsidian/.obsidian/themes/ThinkPad` erzeugt und kann in Obsidian ausgewählt werden.

Nach Änderungen zunächst die passende Build-Variante ausführen und anschließend aktivieren. Vorhandene Dateien, die Home Manager übernehmen soll, gegebenenfalls zuvor sichern oder zusammenführen. Private Schlüssel, Passwörter und lokale Umgebungsdateien bleiben außerhalb dieses Repositorys.
