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
| [Personal](packages/Brewfile.personal) | Extra apps, GitHub CLI/MCP, REA with Ghidra, and research MCPs |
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

## Rex

Homebrew installs [`rex-app`](https://formulae.brew.sh/cask/rex-app) on both Macs (macOS 15+). If you installed Rex manually, review the existing app and `rex` CLI before migrating; `dot` does not remove them.

`dot apply` syncs Rex preferences outside the chezmoi diff; use `dot doctor` to check them. Relaunch Rex after applying, then run `rex config check && rex config reload` for Lua bindings. App-recorded shortcuts stay local.

If a palette is missing, import it from `~/.config/rex/themes/` in Rex **Settings → Themes**, then reapply. `dot` can import missing palettes if Rex is open and Remote Control is already enabled.
