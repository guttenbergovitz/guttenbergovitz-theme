# Guttenbergovitz

> *"It's not the notes you play, it's the notes you don't play."* — Miles Davis

A warm, low-contrast color theme inspired by vintage book printing, aged paper, and late-night jazz aesthetics. Designed to cut harsh blue light and visual noise without sacrificing clarity — available in **Dark**, **Light**, purple-toned **Royal**, Lake Como-inspired **Como** and **Como Monochrome**, plus low-saturation **Monochrome** variants across 21 editors, terminals, multiplexers, browsers, and AI coding tools.

---

## Philosophy

- **Warmth over glare** — charcoal ink and aged parchment replace stark `#000`/`#fff` and cold blues.
- **Restrained syntax** — every color carries semantic weight; comments fade into the margin (`~2.4:1`, Nord-inspired) so your code stays in focus.
- **Single source of truth** — all ports are derived from and validated against [`palette.json`](palette.json) for consistent colors everywhere you work.

## Ports

| Editors | Terminals | Multiplexers | AI Tools | Browsers |
|---------|-----------|--------------|----------|----------|
| [VS Code](vscode/README.md) *(+ Cursor, Kiro)* | [Kitty](kitty/README.md) | [tmux](tmux/README.md) | [Claude Code](claude-code/README.md) | [Firefox](firefox/README.md) |
| [Neovim](nvim/README.md) | [iTerm2](iterm/README.md) | [Zellij](zellij/README.md) | [Pi](pi/README.md) | |
| [Vim](vim/README.md) | [Ghostty](ghostty/README.md) | | [Herdr](herdr/README.md) | |
| [Helix](helix/README.md) | [Warp](warp/README.md) | | [OpenCode](opencode/README.md) | |
| [Zed](zed/README.md) | | | [Kimi Code](kimi/README.md) | |
| [JetBrains](jetbrains/README.md) | | | [Kiro CLI](kiro-cli/README.md) | |
| | | | [Codex CLI](codex/README.md) | |

## Quick Install

```bash
git clone https://github.com/guttenbergovitz/guttenbergovitz-theme.git
cd guttenbergovitz-theme
make install
```

Interactive CLI installer supporting all 21 platforms. You can also target a single platform directly:

```bash
python3 scripts/install_theme.py neovim
python3 scripts/install_theme.py herdr light
python3 scripts/install_theme.py codex
```

## Palette

### Dark (default)

| Swatch | Hex | Role |
|--------|-----|------|
| ![#232326](https://placehold.co/16x16/232326/232326.png) | `#232326` | Background |
| ![#d4be98](https://placehold.co/16x16/d4be98/d4be98.png) | `#d4be98` | Foreground, variables, punctuation |
| ![#5e5e62](https://placehold.co/16x16/5e5e62/5e5e62.png) | `#5e5e62` | Comments, docstrings *(italic)* |
| ![#a96b69](https://placehold.co/16x16/a96b69/a96b69.png) | `#a96b69` | Keywords, operators, tags |
| ![#89a87d](https://placehold.co/16x16/89a87d/89a87d.png) | `#89a87d` | Strings |
| ![#d6b986](https://placehold.co/16x16/d6b986/d6b986.png) | `#d6b986` | Types, classes, constants, numbers |
| ![#d79969](https://placehold.co/16x16/d79969/d79969.png) | `#d79969` | Functions, methods |
| ![#b194a3](https://placehold.co/16x16/b194a3/b194a3.png) | `#b194a3` | Booleans, attributes, decorators |
| ![#89b4ac](https://placehold.co/16x16/89b4ac/89b4ac.png) | `#89b4ac` | Macros, regex |

### Light

| Swatch | Hex | Role |
|--------|-----|------|
| ![#f5f3f0](https://placehold.co/16x16/f5f3f0/f5f3f0.png) | `#f5f3f0` | Background |
| ![#5a4a3a](https://placehold.co/16x16/5a4a3a/5a4a3a.png) | `#5a4a3a` | Foreground, variables, punctuation |
| ![#a19f9e](https://placehold.co/16x16/a19f9e/a19f9e.png) | `#a19f9e` | Comments, docstrings *(italic)* |
| ![#8b4c4a](https://placehold.co/16x16/8b4c4a/8b4c4a.png) | `#8b4c4a` | Keywords, operators, tags |
| ![#6b8860](https://placehold.co/16x16/6b8860/6b8860.png) | `#6b8860` | Strings |
| ![#9c7d3e](https://placehold.co/16x16/9c7d3e/9c7d3e.png) | `#9c7d3e` | Types, classes, constants, numbers |
| ![#b8784c](https://placehold.co/16x16/b8784c/b8784c.png) | `#b8784c` | Functions, methods |
| ![#956d7e](https://placehold.co/16x16/956d7e/956d7e.png) | `#956d7e` | Booleans, attributes, decorators |
| ![#6b958f](https://placehold.co/16x16/6b958f/6b958f.png) | `#6b958f` | Macros, regex |

### Royal

| Swatch | Hex | Role |
|--------|-----|------|
| ![#32243f](https://placehold.co/16x16/32243f/32243f.png) | `#32243f` | Background |
| ![#e2d2bc](https://placehold.co/16x16/e2d2bc/e2d2bc.png) | `#e2d2bc` | Foreground, variables, punctuation |
| ![#6f6178](https://placehold.co/16x16/6f6178/6f6178.png) | `#6f6178` | Comments, docstrings *(italic)* |
| ![#c47f8a](https://placehold.co/16x16/c47f8a/c47f8a.png) | `#c47f8a` | Keywords, operators, tags |
| ![#9cb583](https://placehold.co/16x16/9cb583/9cb583.png) | `#9cb583` | Strings |
| ![#dcbe8c](https://placehold.co/16x16/dcbe8c/dcbe8c.png) | `#dcbe8c` | Types, classes, constants, numbers |
| ![#d29a72](https://placehold.co/16x16/d29a72/d29a72.png) | `#d29a72` | Functions, methods |
| ![#c79bcd](https://placehold.co/16x16/c79bcd/c79bcd.png) | `#c79bcd` | Booleans, attributes, decorators |
| ![#93b8b0](https://placehold.co/16x16/93b8b0/93b8b0.png) | `#93b8b0` | Macros, regex |

### Como

Lake Como-inspired dark variant with deep teal-slate surfaces and muted azure accents.

| Swatch | Hex | Role |
|--------|-----|------|
| ![#0e2e34](https://placehold.co/16x16/0e2e34/0e2e34.png) | `#0e2e34` | Background |
| ![#d6c4a4](https://placehold.co/16x16/d6c4a4/d6c4a4.png) | `#d6c4a4` | Foreground, variables, punctuation |
| ![#596c6f](https://placehold.co/16x16/596c6f/596c6f.png) | `#596c6f` | Comments, docstrings *(italic)* |
| ![#c27268](https://placehold.co/16x16/c27268/c27268.png) | `#c27268` | Keywords, operators, tags |
| ![#93ad7e](https://placehold.co/16x16/93ad7e/93ad7e.png) | `#93ad7e` | Strings |
| ![#d4b575](https://placehold.co/16x16/d4b575/d4b575.png) | `#d4b575` | Types, classes, constants, numbers |
| ![#d39362](https://placehold.co/16x16/d39362/d39362.png) | `#d39362` | Functions, methods |
| ![#b58cb3](https://placehold.co/16x16/b58cb3/b58cb3.png) | `#b58cb3` | Booleans, attributes, decorators |
| ![#82b7b0](https://placehold.co/16x16/82b7b0/82b7b0.png) | `#82b7b0` | Macros, regex |

### Como Monochrome

Low-saturation teal-gray sibling of Como. Keeps the deep Lake Como backgrounds while removing hue noise from syntax and UI colors.

| Swatch | Hex | Role |
|--------|-----|------|
| ![#0e2e34](https://placehold.co/16x16/0e2e34/0e2e34.png) | `#0e2e34` | Background |
| ![#c9d6d8](https://placehold.co/16x16/c9d6d8/c9d6d8.png) | `#c9d6d8` | Foreground, variables, punctuation |
| ![#63696b](https://placehold.co/16x16/63696b/63696b.png) | `#63696b` | Comments, docstrings *(italic)* |
| ![#83979c](https://placehold.co/16x16/83979c/83979c.png) | `#83979c` | Keywords, operators, tags |
| ![#a0b0b4](https://placehold.co/16x16/a0b0b4/a0b0b4.png) | `#a0b0b4` | Strings |
| ![#aec3c8](https://placehold.co/16x16/aec3c8/aec3c8.png) | `#aec3c8` | Types, classes, constants, numbers |
| ![#96aeb2](https://placehold.co/16x16/96aeb2/96aeb2.png) | `#96aeb2` | Functions, methods |
| ![#9cb8bd](https://placehold.co/16x16/9cb8bd/9cb8bd.png) | `#9cb8bd` | Booleans, attributes, decorators |
| ![#a6babe](https://placehold.co/16x16/a6babe/a6babe.png) | `#a6babe` | Macros, regex |

### Monochrome

Low-saturation tonal siblings derived from each parent background hue. Lightness relationships are preserved, so contrast stays familiar while hue noise disappears.

**Monochrome (dark)**

| Swatch | Hex | Role |
|--------|-----|------|
| ![#232326](https://placehold.co/16x16/232326/232326.png) | `#232326` | Background |
| ![#c3c3d0](https://placehold.co/16x16/c3c3d0/c3c3d0.png) | `#c3c3d0` | Foreground, variables, punctuation |
| ![#606067](https://placehold.co/16x16/606067/606067.png) | `#606067` | Comments, docstrings *(italic)* |
| ![#7e7e93](https://placehold.co/16x16/7e7e93/7e7e93.png) | `#7e7e93` | Keywords, operators, tags |
| ![#9d9cae](https://placehold.co/16x16/9d9cae/9d9cae.png) | `#9d9cae` | Strings |
| ![#b5b5ca](https://placehold.co/16x16/b5b5ca/b5b5ca.png) | `#b5b5ca` | Types, classes, constants, numbers |
| ![#a8a8c0](https://placehold.co/16x16/a8a8c0/a8a8c0.png) | `#a8a8c0` | Functions, methods |
| ![#908fa9](https://placehold.co/16x16/908fa9/908fa9.png) | `#908fa9` | Booleans, attributes, decorators |
| ![#a3a2b6](https://placehold.co/16x16/a3a2b6/a3a2b6.png) | `#a3a2b6` | Macros, regex |

**Light Monochrome**

| Swatch | Hex | Role |
|--------|-----|------|
| ![#f5f3f0](https://placehold.co/16x16/f5f3f0/f5f3f0.png) | `#f5f3f0` | Background |
| ![#534c41](https://placehold.co/16x16/534c41/534c41.png) | `#534c41` | Foreground, variables, punctuation |
| ![#a29e98](https://placehold.co/16x16/a29e98/a29e98.png) | `#a29e98` | Comments, docstrings *(italic)* |
| ![#6b5f4c](https://placehold.co/16x16/6b5f4c/6b5f4c.png) | `#6b5f4c` | Keywords, operators, tags |
| ![#877c6b](https://placehold.co/16x16/877c6b/877c6b.png) | `#877c6b` | Strings |
| ![#8f816d](https://placehold.co/16x16/8f816d/8f816d.png) | `#8f816d` | Types, classes, constants, numbers |
| ![#958772](https://placehold.co/16x16/958772/958772.png) | `#958772` | Functions, methods |
| ![#837560](https://placehold.co/16x16/837560/837560.png) | `#837560` | Booleans, attributes, decorators |
| ![#968a7a](https://placehold.co/16x16/968a7a/968a7a.png) | `#968a7a` | Macros, regex |

**Royal Monochrome**

| Swatch | Hex | Role |
|--------|-----|------|
| ![#32243f](https://placehold.co/16x16/32243f/32243f.png) | `#32243f` | Background |
| ![#d7d1de](https://placehold.co/16x16/d7d1de/d7d1de.png) | `#d7d1de` | Foreground, variables, punctuation |
| ![#6b676f](https://placehold.co/16x16/6b676f/6b676f.png) | `#6b676f` | Comments, docstrings *(italic)* |
| ![#9b90a6](https://placehold.co/16x16/9b90a6/9b90a6.png) | `#9b90a6` | Keywords, operators, tags |
| ![#b3aabc](https://placehold.co/16x16/b3aabc/b3aabc.png) | `#b3aabc` | Strings |
| ![#c6bcd1](https://placehold.co/16x16/c6bcd1/c6bcd1.png) | `#c6bcd1` | Types, classes, constants, numbers |
| ![#b1a5bd](https://placehold.co/16x16/b1a5bd/b1a5bd.png) | `#b1a5bd` | Functions, methods |
| ![#bbaec9](https://placehold.co/16x16/bbaec9/bbaec9.png) | `#bbaec9` | Booleans, attributes, decorators |
| ![#bcb3c7](https://placehold.co/16x16/bcb3c7/bcb3c7.png) | `#bcb3c7` | Macros, regex |

## Language & Semantic Support

First-class TextMate, Tree-sitter, and LSP semantic token rules for **Rust, Go, Python, Ruby, PHP, Java, C#, TypeScript/TSX, Lua, Shell, YAML, JSON, TOML, CSS, and Regex**.

- **Warm ANSI remap** *(dark, royal, and como variants)*: blue → orange, magenta → red, cyan → green so terminal output stays warm and cohesive. Light keeps standard ANSI mappings. Monochrome variants use a low-saturation tonal ANSI ramp built from the same background hue.
- **Italics**: Comments and docstrings use italics across editors. In Neovim, set `vim.g.guttenbergovitz_italics = true` before `:colorscheme guttenbergovitz`.

## Development & Validation

```bash
make validate        # Verify color consistency across all theme families
make check.palette   # Ensure all theme files only use palette.json colors
make gen.iterm       # Regenerate generated platform themes from palette.json
make package.firefox # Build Firefox .xpi packages (all eight variants)
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on adding ports or modifying colors.

## Credits

Inspired by [Nord](https://www.nordtheme.com/), [Gruvbox](https://github.com/morhetz/gruvbox), [Poimandres](https://github.com/drcmda/poimandres-theme), and [Everforest](https://github.com/sainnhe/everforest).

---

*"Make it simple, but significant."*
