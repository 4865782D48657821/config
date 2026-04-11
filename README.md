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
