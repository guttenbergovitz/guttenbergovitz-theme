# Codex CLI

Guttenbergovitz for the Codex CLI terminal interface, distributed as TextMate `.tmTheme` files. Codex uses these themes to syntax-highlight fenced Markdown code blocks and file diffs; the terminal's own theme controls the rest of the interface. See the [Codex CLI customization guide](https://learn.chatgpt.com/docs/cli-customization#syntax-highlighting-and-themes).

## Install

Using the repository installer:

```bash
python3 scripts/install_theme.py codex
```

Or copy the themes manually:

```bash
codex_home="${CODEX_HOME:-$HOME/.codex}"
mkdir -p "$codex_home/themes"
cp codex/*.tmTheme "$codex_home/themes/"
```

If `CODEX_HOME` is set, the installer and manual command use that directory. Otherwise, they use `~/.codex`.

## Select a theme

Open Codex CLI, run `/theme`, preview the available themes, and select a Guttenbergovitz variant.

| Variant | File |
|---------|------|
| Dark | `guttenbergovitz.tmTheme` |
| Light | `guttenbergovitz-light.tmTheme` |
| Royal | `guttenbergovitz-royal.tmTheme` |
| Como | `guttenbergovitz-como.tmTheme` |
| Como Monochrome | `guttenbergovitz-como-monochrome.tmTheme` |
| Monochrome | `guttenbergovitz-monochrome.tmTheme` |
| Light Monochrome | `guttenbergovitz-light-monochrome.tmTheme` |
| Royal Monochrome | `guttenbergovitz-royal-monochrome.tmTheme` |

These files are generated from [`palette.json`](../palette.json) with `python3 scripts/generate_themes.py`.
