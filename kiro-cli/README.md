# Guttenbergovitz for Kiro CLI

A warm, vintage-inspired theme for the [Kiro CLI](https://kiro.dev/) TUI, matching the Guttenbergovitz colour scheme.

## Requirements

- Kiro CLI **3.7.1 or newer**.
- Custom themes are gated behind the `themes_v2` feature flag. Kiro CLI ignores custom theme files unless the flag is enabled at launch.

## Install

Copy the theme into the Kiro CLI themes directory:

```bash
mkdir -p ~/.kiro/themes
cp guttenbergovitz.json ~/.kiro/themes/
```

Or use the repository installer:

```bash
python3 scripts/install_theme.py "kiro cli"
```

## Enable custom themes

Add the feature flag to your shell configuration, then open a new shell.

For zsh or bash:

```bash
export KIRO_ENABLED_FEATURES='["themes_v2"]'
```

For fish:

```fish
set -gx KIRO_ENABLED_FEATURES '["themes_v2"]'
```

To try it for one launch only:

```bash
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli
```

Without this flag, Kiro CLI keeps using its built-in `default` or `classic` theme even if `chat.theme` is set to `guttenbergovitz`.

## Select a variant

```bash
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz dark
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz light
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz royal
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz como
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz como-monochrome
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz monochrome
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz light-monochrome
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme set guttenbergovitz royal-monochrome
```

Verify the active theme:

```bash
KIRO_ENABLED_FEATURES='["themes_v2"]' kiro-cli _ theme get
```

`chat.theme` is written to `~/.kiro/settings/cli.json`; the selected variant is stored in `~/.kiro/settings/kiro_cli_theme.json`. New Kiro CLI sessions pick up the change.

## Notes

- All eight variants live in one file: `guttenbergovitz.json`.
- The theme extends the built-in `classic` theme for its TUI presentation and overrides the colour tokens with values from [`palette.json`](../palette.json).
- `KIRO_THEME` and `KIRO_THEME_VARIANT` environment variables override the saved selection. Unset them if the wrong theme or variant keeps appearing.
- Custom themes are an experimental Kiro CLI feature; the hidden `_ theme` commands and the feature flag may change in future releases.
