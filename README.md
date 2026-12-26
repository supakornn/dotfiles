# dotfiles

My macOS setup: Fish, Ghostty, Rex, [Neovim](home/dot_config/nvim/README.md), and Pi.

## Setup

Back up existing configs first. Microsoft apps, Zoom, and Chrome are installed manually.

```sh
git clone https://github.com/supakornn/dotfiles.git ~/Documents/dotfiles
cd ~/Documents/dotfiles
./dot init --profile personal  # or --profile work
```

| Scope | What it adds |
| --- | --- |
| [Base](packages/Brewfile.base) | Shared apps, runtimes, configs, Pi packages, skills, and Cua |
| [Personal](packages/Brewfile.personal) | Extra apps, FreeRDP, GitHub CLI/MCP, REA with Ghidra, and research MCPs |
| [Work](packages/Brewfile.work) | No extra packages. Manages only Cua MCP; sets no Pi provider or model defaults. |

Both profiles include Base. `dot` refuses profile switches and leaves existing software in place.

## Updates

```sh
./dot diff            # Preview chezmoi changes
./dot apply           # Apply configuration
./dot init            # Also install dependencies (add --upgrade to allow Homebrew upgrades)
./dot doctor          # Check setup without changing it
./dot package list    # List packages by scope
```

Homebrew owns apps and standalone tools, Mise owns runtimes, and chezmoi owns [config](home/). Pi packages, [agent skills](packages/skills.json), Cua, and REA use their own installers.

Credentials and local state stay unmanaged. Back up customizations to managed MCP entries; `--force` skips prompts and makes no backups. To roll back, restore prior sources or backups, then preview and apply.
