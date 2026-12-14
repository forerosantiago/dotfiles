# Fedora KDE dotfiles

My desktop setup for Fedora KDE Plasma Desktop.

# Requirements

Use Fedora KDE with Plasma 6 and KWin. My current machine runs Fedora 44. Git and [chezmoi](https://www.chezmoi.io/) manage the configuration. The tunnel script requires `cloudflared`.

## What chezmoi installs and configures

| Component | What you get |
| --- | --- |
| [Special Workspace](https://github.com/Qehbr/kde-special-workspace) | The bundled KWin script moves windows to desktop 4 and brings them back to the current desktop on demand. |
| Global shortcuts | Keyboard bindings for desktop navigation, window management, media controls and Spectacle screenshots. |
| KRunner | Baloo file search enabled, with favorites for web shortcuts, sessions, power controls, applications and system settings. |
| [tunnel.sh](executable_tunnel.sh) | An executable Bash helper installed at `~/tunnel.sh` that starts a named Cloudflare tunnel for a local port. |

## Set up a new machine

Install Git and chezmoi, then preview the changes before applying them.

```bash
sudo dnf install git chezmoi
chezmoi init https://github.com/forerosantiago/dotfiles.git
chezmoi diff
```

Back up any KDE settings you want to keep. This setup manages entire configuration files, including global shortcuts. Review [kwinrc](dot_config/kwinrc) for monitor-specific IDs and the personal XWayland setting `XwaylandEisNoPromptApps=python` before applying it.

```bash
chezmoi apply
```

Sign out and back in to reload the Plasma session. If the window shortcuts do not respond, check that **Special Workspace** is enabled under **System Settings → Window Management → KWin Scripts**.

## Keyboard shortcuts

| Keys | Action |
| --- | --- |
| `Alt + W` | Toggle WhatsApp Web |
| `Alt + S` | Toggle Spotify |
| `Alt + C` | Toggle ChatGPT |
| `Alt + M` | Toggle Mailspring |
| `Ctrl + F1` through `Ctrl + F4` | Switch directly to desktop 1–4 |

## Share a local service

The helper assumes an existing Cloudflare tunnel named `local` with a public hostname of `local.forero.co`. Install `cloudflared` separately and configure your own tunnel credentials and DNS route. Update `DOMAIN` and `TUNNEL` in the script to match your setup. Credentials are excluded from this repository.

Only expose services you intend to share. Configure access controls before sharing private applications.

```bash
~/tunnel.sh 8080
```

This forwards requests from `https://local.forero.co` to `http://127.0.0.1:8080`. Run `~/tunnel.sh` without arguments to enter a port interactively. Press `Ctrl+C` to stop this connector.

## Credits

[Special Workspace 1.1](dot_local/share/kwin/scripts/kde-special-workspace) by Yuriy Rusanov is distributed under [GPL-2.0-or-later](dot_local/share/kwin/scripts/kde-special-workspace/LICENSE).
