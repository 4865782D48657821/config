# ❄️ Dotfiles: NixOS + Home Manager

Mein persönliches, reproduzierbares Setup für eine produktive Terminal-Umgebung. Vollständig modularisiert und im einheitlichen **Catppuccin Frappe** Look.

## 🛠 Tech Stack

* **OS:** [NixOS](https://nixos.org/)
* **Shell:** `zsh` + [Oh My Zsh](https://ohmyz.sh/) + [Starship Prompt](https://starship.rs/)
* **Editor:** [Helix](https://helix-editor.com/) (Vim-inspired Keybinds)
* **Multiplexer:** [Zellij](https://zellij.dev/)
* **CLI Tools:** `eza` (ls-alternative), `bat` (cat-clone), `fd`, `ripgrep`

## 📂 Struktur

| Datei | Beschreibung |
| :--- | :--- |
| `home.nix` | Zentrale Steuerung, User-Infos & globale Pakete |
| `zsh.nix` | Zsh-Konfiguration, Aliase & Oh My Zsh Plugins |
| `starship.nix` | Prompt-Design & Catppuccin Paletten |
| `zellij.nix` | Layouts & Keybinds für den Multiplexer |
| `helix.nix` | Editor-Settings & LunarVim-Style Keybinds |


## Vorschau

<img width="1470" height="923" alt="Image" src="https://github.com/user-attachments/assets/40598661-fcde-4793-b542-eb03fcae6685" />

## 🚀 Installation

### 1. Repository klonen
```bash
git clone [https://github.com/4865782D48657821/config.git](https://github.com/4865782D48657821/config.git)
```

### 2. Home Manager anwenden
Stelle sicher, dass in der home.nix der Username auf fast gesetzt ist.

```bash
# Initialer Switch
home-manager switch -f home.nix
```

## Open WebUI

`open-webui.nix` startet ein Slim-Image mit rootless Podman als
systemd-User-Service. `open-webui.Containerfile` fixiert das Basisimage und
NumPy auf 2.3.5, da neuere NumPy-Wheels auf dem Core 2 Duo nicht starten.
Das Image wird beim ersten Start gebaut; lokale KI-Pakete werden nicht
über Nix installiert.
Nach `sudo nixos-rebuild switch` startet der Dienst bei der Anmeldung.
Bei einem separaten Home-Manager-Switch lässt er sich mit
`systemctl --user enable --now open-webui.service` starten.

Weboberfläche: <http://127.0.0.1:8080>. Beim ersten Aufruf ein Konto
anlegen und den Modellanbieter unter den Admin-Einstellungen konfigurieren.
Die Daten liegen unter `~/.local/share/open-webui`, Logs sind mit
`journalctl --user -u open-webui.service` erreichbar.

Ollama auf tc2 ist unter `http://192.168.10.12:11434` angebunden.
Der Service liest `~/.config/open-webui/database.env` (Modus `0600`) für
`PGVECTOR_DB_URL` und die Remote-Embedding-Einstellungen. Diese Datei
enthält das Datenbankpasswort und gehört nicht ins Repository.
Weitere Dienste und Zugangsdaten lassen sich in den Admin-Einstellungen
eintragen. Für Dokumentensuche mit Slim sind zusätzlich externe Embeddings
und PostgreSQL/pgvector nötig; PDF-/Office-Extraktion benötigt einen externen
Extractor.

Für Image-Updates den Basisimage-Digest in `open-webui.Containerfile`
aktualisieren und die Nix-Konfiguration erneut anwenden. Der Dienst baut
das abgeleitete Image vor dem Start; unveränderte Builds nutzen den Cache.
