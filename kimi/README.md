# Guttenbergovitz for Kimi Code

## Install

Copy themes to the Kimi Code themes directory:

```bash
mkdir -p ~/.kimi-code/themes
cp guttenbergovitz.json ~/.kimi-code/themes/
cp guttenbergovitz-light.json ~/.kimi-code/themes/
cp guttenbergovitz-royal.json ~/.kimi-code/themes/
cp guttenbergovitz-como.json ~/.kimi-code/themes/
cp guttenbergovitz-como-monochrome.json ~/.kimi-code/themes/
cp guttenbergovitz-monochrome.json ~/.kimi-code/themes/
cp guttenbergovitz-light-monochrome.json ~/.kimi-code/themes/
cp guttenbergovitz-royal-monochrome.json ~/.kimi-code/themes/
```

Or use the repo installer:

```bash
python3 scripts/install_theme.py "kimi code"
```

Then in Kimi Code:

```
/theme
```

Select `Custom: guttenbergovitz`, `Custom: guttenbergovitz-light`, `Custom: guttenbergovitz-royal`, `Custom: guttenbergovitz-como`, `Custom: guttenbergovitz-como-monochrome`, or a `Custom: *-monochrome` variant.

## Alternative: tui.toml

Set the theme in `~/.kimi-code/tui.toml`:

```toml
theme = "guttenbergovitz"
```

## Notes

- All eight themes (dark, light, royal, como, como-monochrome, and three monochrome variants) override all built-in color tokens (`primary`, `accent`, text, borders, diffs, `roleUser`, `shellMode`) with colors from [`palette.json`](../palette.json).
- Editing the active theme file requires `/reload-tui` (or switching themes back and forth) to apply changes.
