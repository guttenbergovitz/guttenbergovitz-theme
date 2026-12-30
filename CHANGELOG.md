# Changelog

All notable changes to **Guttenbergovitz Theme** are documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added
- **Como Monochrome variant**: Added `como-monochrome` — a low-saturation teal-gray sibling of Como — across all 21 ports, with installer, validation, palette checks, CI coverage, and documentation.
- **Como variant**: Added `como` — a dark Lake Como-inspired teal-slate variant with muted azure accents — across all 21 ports (VS Code, Neovim, Vim, Helix, Zed, JetBrains `.icls` + UI theme, Kitty, iTerm2, Ghostty, Warp, tmux, Zellij, Firefox, Codex CLI, Claude Code, Pi, OpenCode, Kimi Code, Herdr, and Kiro CLI), with palette validation, installer support, CI coverage, and documentation.

## [1.7.0] - 2026-12-10

### Added
- **Codex CLI theme**: Added six generated TextMate themes from `palette.json`, installer support for `$CODEX_HOME/themes`, consistency and palette validation, CI coverage, and Codex CLI installation documentation.

## [1.6.2] - 2026-12-08

### Fixed
- **JetBrains UI**: Registered the `Monochrome`, `Light Monochrome`, and `Royal Monochrome` theme providers in `plugin.xml`. The `.theme.json` files shipped since 1.6.0 but had no `<themeProvider>` entries, so those UI themes were not selectable in Settings → Appearance.

### Changed
- **JetBrains Marketplace publishing**: Switched CI to the current `POST /api/updates/upload` endpoint with Bearer auth, and upload a Gradle-style distribution zip (`<plugin>/lib/<plugin>.jar`). The archive now also includes the six `.icls` editor schemes, which the previous ad-hoc zip step omitted.

## [1.6.1] - 2026-12-08

### Fixed
- **Neovim**: Fixed a syntax error in `lua/guttenbergovitz/init.lua` where a stray `end` after the `royal` palette closed the `if` chain early. The `monochrome` variants added in 1.6.0 were appended after that `end`, making the module invalid Lua, so `colorscheme guttenbergovitz` failed with "could not load the colorscheme". Restored the `elseif` chain and added the missing `else`/`end` for the `dark` fallback; all six variants now load correctly.

### Added
- **CI**: Added `make check.lua` and a corresponding CI step that runs `luac -p` over every `.lua` file, plus wired the check into the optional pre-commit hook.

## [1.6.0] - 2026-12-06

### Added
- **Monochrome variant family**: Added `monochrome`, `light-monochrome`, and `royal-monochrome` — low-saturation tonal siblings derived from each parent background hue — across all 20 ports, with palette blocks (`palette.json` 2.2.0), generators, installer support, validation, palette checks, VS Code contributions, Firefox packaging, and documentation. The new variants preserve parent lightness relationships while removing hue noise.
- **Kiro CLI theme**: Added `kiro-cli/guttenbergovitz.json` with Dark, Light, and Royal variants, installer support, validation, palette checks, CI coverage, and documentation. Custom themes require Kiro CLI 3.7.1+ with `KIRO_ENABLED_FEATURES='["themes_v2"]'`.

## [1.5.0] - 2026-11-28

### Added
- **Royal variant**: Added a purple-toned dark theme variant (`palette.json` `royal`) across every port — VS Code, Neovim, Vim, Helix, Zed, JetBrains (.icls + UI plugin), Kitty, iTerm2, Ghostty, Warp, tmux, Zellij, Claude Code, Pi, Herdr, OpenCode, Kimi Code, and Firefox — with installer support, validation, palette checks, CI coverage, and documentation.
- **Kimi Code theme**: Added custom themes (`kimi/guttenbergovitz.json` and `kimi/guttenbergovitz-light.json`) covering all built-in color tokens, derived from `palette.json`, with install support in `scripts/install_theme.py`, `validate_kimi()` in `scripts/validate_consistency.py`, palette checks in `scripts/check_palette.py`, CI coverage, and documentation in `kimi/README.md` and `README.md`.

## [1.4.0] - 2026-11-27

### Added
- **Firefox theme**: Added static WebExtension themes (`firefox/dark/manifest.json` and `firefox/light/manifest.json`) generated from `palette.json` via `scripts/generate_themes.py`.
- **Firefox packaging & validation**: Added `make package.firefox` to build `.xpi` archives, `validate_firefox()` in `scripts/validate_consistency.py`, palette checks in `scripts/check_palette.py`, and documentation in `firefox/README.md` and `README.md`.
- **JetBrains RustRover (`org.rust.*`), GoLand (`GO_*`), PyCharm (`PY.*`), IntelliJ (`JAVA_*`, `KOTLIN_*`), & CLion (`OC.*`)**: Added comprehensive syntax highlighting attributes across both `Guttenbergovitz.icls` and `Guttenbergovitz-Light.icls` (including Rust, Go, Python f-strings/annotations, Java, Kotlin, and C/C++ preprocessor/macros/format specifiers), plus `DEFAULT_CLASS_REFERENCE`, `DEFAULT_INSTANCE_FIELD`, `DEFAULT_GLOBAL_VARIABLE`, `DEFAULT_LABEL`, `DEFAULT_PREDEFINED_SYMBOL`, and `DEFAULT_INVALID_STRING_ESCAPE`.
- **Neovim & Zed language coverage**: Added modern Tree-sitter captures (`@variable.member`, `@variable.parameter`, `@function.method`, `@function.method.call`, `@module`, `@string.regexp`, `@number.float`, `@keyword.*`), C/C++/Kotlin overrides (`@keyword.directive.*`, `@constant.macro.*`, `@function.macro.*`, `@type.builtin.*`, `@attribute.kotlin`, `@label.kotlin`), and LSP semantic tokens (`@lsp.type.lifetime`, `@lsp.type.formatSpecifier`, `@lsp.type.escapeSequence`, `@lsp.type.selfKeyword`, `@lsp.type.selfTypeKeyword`, `@lsp.type.builtinType`, `@lsp.mod.mutable`, `@lsp.mod.static`) in `lua/guttenbergovitz/init.lua`, plus `lifetime`, `function.macro`, `preproc`, `type.builtin`, `enum`, `variant`, `namespace`, and `punctuation.*` in `templates/zed.json.tmpl` / `zed/guttenbergovitz.json` and `type.enum.variant` in Helix.

### Fixed
- **Italics restricted to comments**: Removed non-comment italics (`*.async` and Java package/import modifiers in VS Code and Neovim, `GO_SHADOWING_VARIABLE` in JetBrains, `link_uri` in Zed, and `org.rust.DOC_STRONG` bold+italic -> bold).
- **JetBrains consistency**: Fixed Go comment colors (`go.line.comment`, `go.block.comment` from `#7c7c7c` to `#5e5e62`) and `go.operators` (`red`), aligned `JS.REGEXP` to `cyan`, aligned `PY.DECORATOR` and `DEFAULT_METADATA` to `purple`, and added `EFFECT_COLOR` to `DEFAULT_REASSIGNED_*`.
- **Neovim cross-IDE parity**: Fixed `@operator.go` (`red`), `@lsp.type.macro` (`cyan`), `@variable.builtin.rust` (`red`), `@lsp.type.enumMember` (`yellow`), `@decorator.python` (`purple`), `@label` (`yellow`), and `@namespace` (`yellow`).
- **Validation**: Extended `validate_jetbrains()` in `scripts/validate_consistency.py` to validate `DEFAULT_*`, `org.rust.*`, `GO_*`, `JS.REGEXP`, and `PY.DECORATOR` syntax attributes.

## [1.3.0] - 2026-11-23

### Changed
- **Dark mode comments**: Tuned `semantic.comment` from `#7c7c7c` (`3.75:1`) to `#5e5e62` (`2.43:1`, matching Nord-style muted legibility) across VS Code, Neovim, Vim, Helix, Zed, and JetBrains, while keeping UI dim text and line numbers at `#7c7c7c`.
- **Light mode yellow**: Darkened `yellow` from `#b8995a` (`2.45:1`) to `#9c7d3e` (`3.50:1`) for legible types, classes, constants, and numbers without sacrificing the warm, low-contrast aesthetic.
- **Docstrings**: Mapped `@string.documentation` (Neovim), `string.quoted.docstring` / `string.quoted.docstring.multi` (VS Code), and `comment.doc` (Zed) to muted italic comment styling instead of green string highlighting.
- **Cross-IDE semantic parity**:
  - Unified `operator` to `red` (`@operator` in Neovim, `Operator` in Vim).
  - Unified `macro` to `cyan` (`@function.macro` / `@constant.macro` in Neovim, `Macro` in Vim).
  - Unified `boolean` and `constant.builtin` to `purple` across `palette.json`, VS Code, Neovim, Vim, Helix, and Zed.
  - Unified `attribute` / `decorator` to `purple` across `palette.json` and Zed.
  - Unified `@variable.builtin` (`self` / `this`) to `red` in Neovim to match VS Code and Helix.
- **README**: Rewritten with a clearer Philosophy section, updated palette swatches, 18-platform ports table, and quick-install instructions.

### Added
- **Zed syntax completeness**: Added `comment.doc`, `constant.builtin`, `variable.special`, `function.method`, `string.regex`, `string.escape`, `label`, `title`, `link_text`, `link_uri`, `emphasis`, and `emphasis.strong` to `templates/zed.json.tmpl` and `zed/guttenbergovitz.json`.
- **Validation coverage**: Extended `scripts/validate_consistency.py` to cover Kitty (light), Ghostty, Warp, JetBrains, tmux, Claude Code, and Pi (15 theme families total). Extended `scripts/check_palette.py` to inspect JetBrains `.icls` hex values.
- **CI workflows**: Expanded `.github/workflows/ci.yml` and `.github/workflows/validate-themes.yml` to validate all new ports and enforce `make check.palette`.

### Fixed
- **Installer (`scripts/install_theme.py`)**: Fixed `AttributeError` crash when selecting `iTerm` or `A` (Install for all), sorted interactive menu keys numerically, and replaced `(None)` with `(manual / config merge)`.
- **VS Code templates**: Synced `templates/vscode-dark.json.tmpl` and `templates/vscode-light.json.tmpl` with `semanticHighlighting` and `semanticTokenColors` so `generate_themes.py` no longer drifts from `vscode/themes/*.json`.
- **JetBrains**: Fixed dark `FileColor` values (`#3c3c2d`, `#3c2d2d`, `#2d2d3c`) in `Guttenbergovitz-Light.theme.json` and aligned `FILESTATUS_*_IGNORED` in `.icls` files with `palette.json` (`git.ignored`).

## [1.2.0] - 2026-10-07

### Added
- Language-specific highlighting and LSP semantic tokens across VS Code, JetBrains, Neovim, Vim, and Helix (Rust, Go, Python, Ruby, PHP, Java, C#, TypeScript, Lua, Shell, YAML, JSON, TOML, CSS, Regex).
- New ports: **tmux** and **Claude Code** (dark and light variants).
- Added tmux, Claude Code, and iTerm to `scripts/install_theme.py`.

## [1.1.2] - 2026-08-18

### Added
- Python and Go language-specific TextMate scopes in VS Code, Tree-sitter overrides in Neovim, and `GO_*` / `go.*` tokens in JetBrains.

### Fixed
- Aligned Python decorator color in Vim with other ports.

## [1.1.1] - 2026-07-30

### Fixed
- Python function calls in JetBrains (`PY.FUNCTION_CALL`, `PY.METHOD_CALL`, `PY.FUNC_DEFINITION`).
- Tree selection contrast in JetBrains Light theme and softer git-ignored file status colors.

## [1.1.0] - 2026-07-23

### Added
- JetBrains Islands UI support (2025.3+).
- New ports: **Pi**, **OpenCode**, and **Herdr**, plus updated Zellij KDL format.

## [1.0.0] - 2025-04-16

### Added
- Initial release with Dark and Light variants for VS Code, Neovim, Vim, Helix, Zed, JetBrains, Kitty, Ghostty, Warp, iTerm, and Zellij.
