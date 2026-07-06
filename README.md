# Caelestia Overrides

Personal override files for Caelestia dotfiles (shell + Hyprland), kept **outside**
Caelestia's own managed directories so they survive `caelestia update` and
`caelestia install` safely.

Built after recovering from a `caelestia install` v2.1.0 upgrade that wiped
`~/.config/hypr` customizations on 2026-06-29/30.

## What's in here

| File | Restore to | Purpose |
|---|---|---|
| `hypr/hypr-vars.lua` | `~/.config/caelestia/hypr-vars.lua` | Hyprland variable overrides (keybinds, cursor theme, etc). Full copy of `variables.lua` defaults with personal edits on top. |
| `hypr/hypr-user.lua` | `~/.config/caelestia/hypr-user.lua` | Custom keybinds (LocalSend, Telegram), cursor idle timeout, wallpaper-mode autostart, Hermes plugin autostart. |
| `cli.json` | `~/.config/caelestia/cli.json` | Caelestia CLI config. Contains `wallpaper.postHook` that fires `awww img` on every wallpaper change (for animated wallpaper engine). Also `theme.iconThemeDark/Light` to keep WhiteSur-dark icons from reverting to Papirus. |
| `shell.json` | `~/.config/caelestia/shell.json` | Caelestia shell config. `background.wallpaperEnabled` toggles between Caelestia's native wallpaper renderer and the awww engine. |
| `bin/wallpaper-mode` | `~/.local/bin/wallpaper-mode` | Toggle script: `wallpaper-mode awww` / `wallpaper-mode default`. Switches wallpaper engine without changing the actual wallpaper (both read from the same `~/.local/state/caelestia/wallpaper/path.txt`). |
| `fish/fish_greeting.fish` | `~/.config/fish/functions/fish_greeting.fish` | Pokemon-colorscripts greeting on new shell (original Caelestia ASCII+fastfetch greeting kept commented inside for easy revert). |

## Restore procedure (after fresh Caelestia install/update wipe)

```bash
git clone https://github.com/xCaptaiN09/caelestia-overrides.git ~/caelestia-overrides-restore
cd ~/caelestia-overrides-restore

mkdir -p ~/.config/caelestia ~/.local/bin ~/.config/fish/functions

cp hypr/hypr-vars.lua ~/.config/caelestia/hypr-vars.lua
cp hypr/hypr-user.lua ~/.config/caelestia/hypr-user.lua
cp cli.json ~/.config/caelestia/cli.json
cp shell.json ~/.config/caelestia/shell.json
cp bin/wallpaper-mode ~/.local/bin/wallpaper-mode
cp fish/fish_greeting.fish ~/.config/fish/functions/fish_greeting.fish

chmod +x ~/.local/bin/wallpaper-mode
hyprctl reload
```

## Other things NOT covered by this repo (rebuild manually if lost)

- **hyprland-patched** (idle cursor animation patch) — source at `~/hyprland-patched`,
  PKGBUILD + patch tracked in `xCaptaiN09/hyprland-patched` repo. `makepkg -si` to rebuild.
- **sddm-fingerprint / SDDM itself** — built from `xCaptaiN09/sddm` branch
  `fingerprint-parallel-auth` (upstream PR #2176). PAM configs
  (`/etc/pam.d/sddm`, `/etc/pam.d/sddm-fingerprint`, `/etc/pam.d/sddm-greeter`)
  are NOT package-managed when built manually via `cmake --install` — must be
  recreated by hand if lost (content documented in project history/chat log).
- **hermes-hyprland plugin** — source at `~/Antigravity/hermes_hyprland_plugin/hermes-hyprland-plugin`,
  rebuild with `cmake -B build -S . && cmake --build build`, copy `.so` to
  `~/.config/hypr/plugins/hermes-hyprland.so`. Must be rebuilt against current
  Hyprland version (plugin ABI is version-locked).
- **VS-Cursors cursor theme** — must be installed separately to `~/.local/share/icons/VS-Cursors`.
- **echo-sddm / pixie-sddm themes** — separate repos (`xCaptaiN09/echo-sddm`, `xCaptaiN09/pixie-sddm`).
- **caelestia-wallpaper-sync.sh** (legacy, polling-based, superseded by the postHook
  approach in `cli.json` — kept only for reference, not actively used).

## Key lesson learned

`caelestia install`/`caelestia update` can silently back up `~/.config` wholesale
to `~/.config.bak/` and reset `~/.config/hypr/*` to fresh defaults. Anything that
needs to survive an update must live in `~/.config/caelestia/hypr-vars.lua` or
`~/.config/caelestia/hypr-user.lua` (loaded via `require()` in `hyprland.lua`),
never edited directly in `~/.config/hypr/hyprland/variables.lua` etc.
