# Pi (LLM TUI) Theme

Guttenbergovitz themes for [Pi](https://pi.dev) — the LLM-powered coding agent TUI.

## Installation

### Via the installer script

Run the interactive installer and select **Pi**:

```bash
make install
```

Or install directly:

```bash
python3 scripts/install_theme.py pi
```

### Manual installation

```bash
mkdir -p ~/.pi/agent/themes
cp pi/guttenbergovitz.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-light.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-royal.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-como.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-como-monochrome.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-monochrome.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-light-monochrome.json ~/.pi/agent/themes/
cp pi/guttenbergovitz-royal-monochrome.json ~/.pi/agent/themes/
```

### Activation

1. Open Pi
2. Run `/settings`
3. Select `guttenbergovitz` (dark), `guttenbergovitz-light`, `guttenbergovitz-royal`, `guttenbergovitz-como`, `guttenbergovitz-como-monochrome`, or a `*-monochrome` variant as your theme

Or set it in `~/.pi/agent/settings.json`:

```json
{
  "theme": "guttenbergovitz"
}
```

## Preview

### Guttenbergovitz (dark)
Warm, vintage-inspired dark theme with reduced blue light. Background `#232326`, foreground `#d4be98`.

### Guttenbergovitz Light
Daylight variant with the same warm character. Background `#f5f3f0`, foreground `#5a4a3a`.

### Guttenbergovitz Royal
Purple-toned variant of the dark theme. Background `#32243f`, foreground `#e2d2bc`.

### Guttenbergovitz Como
Lake Como-inspired variant of the dark theme. Background `#0e2e34`, foreground `#d6c4a4`.

### Guttenbergovitz Como Monochrome
Low-saturation teal-gray variant of Como. Background `#0e2e34`, foreground `#c9d6d8`.

### Guttenbergovitz Monochrome
Low-saturation tonal variant. Background `#232326`, foreground `#c3c3d0`.

### Guttenbergovitz Light Monochrome
Warm low-saturation light variant. Background `#f5f3f0`, foreground `#534c41`.

### Guttenbergovitz Royal Monochrome
Lavender-toned monochrome variant. Background `#32243f`, foreground `#d7d1de`.
