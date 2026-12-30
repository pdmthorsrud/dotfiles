# Unraid shell and Neovim

Trimmed from the main Neovim config, for editing files on the NAS.

## Where things live on the server
| What | Path | Survives reboot |
|---|---|---|
| Neovim program | `/mnt/user/appdata/nvim/{bin,lib,share}` | Yes (SSD) |
| Config, copied from this repo | `/mnt/user/appdata/nvim/config/nvim` | Yes (SSD) |
| Plugins | `/mnt/user/appdata/nvim/data` | Yes (SSD) |
| Undo history | `/mnt/user/appdata/nvim/state` | Yes (SSD) |
| Extra tools (`rg`) | `/mnt/user/appdata/nvim/tools` | Yes (SSD) |
| Aliases | `/boot/config/shell/unraid.bash` | Yes (flash) |
| Line that loads the aliases | `/boot/config/go` | Yes (flash) |

## Install or update the config
1. On the server, check `git --version`. The first start needs git to fetch plugins.
2. On the Mac: `./sync.sh nas`. This replaces the server's config and aliases, keeping one `.bak` of each.
3. Open a new terminal on the server and run `nvim`. Plugins install on first start.

Edit here, then sync. Changes made directly on the server are replaced by the next sync.

## Optional: live grep
`<leader>fg` needs ripgrep. Download the `x86_64-unknown-linux-musl` build from
https://github.com/BurntSushi/ripgrep/releases and put `rg` in `/mnt/user/appdata/nvim/tools`.

## If something breaks
- `nvim --clean` starts without config or plugins.
- `\vi` or `nano` work when the array is stopped.

## Homepage theme
Rosé Pine theme for [Homepage](https://gethomepage.dev), in `homepage/`.

![Preview with sample data](homepage/preview.png)

- Install or update: `./homepage/install.sh nas`. The server's previous config goes to `backup-<time>` in `/mnt/user/appdata/homepage`.
- Edit here, then install. All five files on the server are replaced, including `services.yaml`.
- API keys live in the Homepage container, never in this repo: `HOMEPAGE_VAR_JELLYFIN_API_KEY`, `HOMEPAGE_VAR_IMMICH_API_KEY`, `HOMEPAGE_VAR_UNRAID_API_KEY`, `HOMEPAGE_VAR_QBITTORRENT_API_KEY`.
