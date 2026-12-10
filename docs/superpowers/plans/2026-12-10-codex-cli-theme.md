# Codex CLI Theme Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a fully generated and installable six-variant Guttenbergovitz theme port for OpenAI Codex CLI and prepare the 1.7.0 minor release metadata.

**Architecture:** Extend the existing `palette.json`-driven Python generator to emit TextMate plist (`.tmTheme`) files; register those files in the shared installer; validate their structure and palette colors using the existing validation scripts and CI. Document installation, activation, and the syntax-highlighting scope of Codex themes.

**Tech Stack:** Python 3.11 standard library (`plistlib`, `json`, `pathlib`), TextMate `.tmTheme` plist format, GitHub Actions YAML, Markdown.

---

## File map

- `scripts/generate_themes.py`: Generate all six Codex `.tmTheme` files from `palette.json`.
- `codex/README.md` and `codex/*.tmTheme`: Codex usage documentation and generated variants.
- `scripts/install_theme.py`: Add Codex CLI to the platform registry, respect `CODEX_HOME`, and copy all variants.
- `scripts/validate_consistency.py`: Compare generated Codex foreground/background and semantic scope colors to the palette.
- `scripts/check_palette.py`: Include every generated Codex file in the allowed-color scan.
- `.github/workflows/ci.yml`: Parse generated plist files and validate required theme names/structure.
- `.github/workflows/validate-themes.yml`: Trigger its consistency workflow when Codex port files change.
- `README.md`, `CONTRIBUTING.md`: Update port inventory, count, install references, and contributor file map.
- `CHANGELOG.md`, `vscode/package.json`: Record the feature and align the package SemVer version to `1.7.0`.

## Task 1: Generate Codex TextMate themes

**Files:** `scripts/generate_themes.py`, `codex/guttenbergovitz*.tmTheme`

- [x] Add a generator that builds a standard TextMate plist document with a theme name, palette background and foreground, and scope rules for comments, keywords, operators, strings, types, constants, functions, variables, parameters, properties, booleans, attributes, tags, and punctuation.
- [x] Use the shared `VARIANTS`, `variant_suffix`, `variant_name`, and palette semantic mappings to render `dark`, `light`, `royal`, `monochrome`, `light-monochrome`, and `royal-monochrome`.
- [x] Add the Codex generation block to `main()` so `python3 scripts/generate_themes.py` writes six files in `codex/`.
- [x] Run the generator and inspect the six outputs for distinct variant names, correct palette mappings, and stable plist formatting.

## Task 2: Validate Codex theme contents

**Files:** `scripts/validate_consistency.py`, `scripts/check_palette.py`, `.github/workflows/ci.yml`

- [x] Add `validate_codex()` to parse each `.tmTheme` with `plistlib`, check its expected display name, and compare the background, foreground, and defined semantic TextMate scope colors with the appropriate palette variant.
- [x] Call `validate_codex()` from the consistency validator's main flow and include every generated `.tmTheme` in `scripts/check_palette.py`'s `FILES` list.
- [x] Add a CI plist parsing step that loads each of the six Codex files and verifies each has a top-level `name` and `settings` list.
- [x] Run `make validate`, `make check.palette`, and the same plist parsing check locally; expect each to complete successfully.

```bash
python3 - <<'PY'
import plistlib
from pathlib import Path

for path in sorted(Path("codex").glob("*.tmTheme")):
    theme = plistlib.loads(path.read_bytes())
    assert isinstance(theme.get("name"), str) and theme["name"]
    assert isinstance(theme.get("settings"), list)
    print(f"plist OK: {path}")
PY
```

## Task 3: Add installer support

**Files:** `scripts/install_theme.py`

- [x] Register Codex CLI as a new platform with six source/destination file pairs under `$CODEX_HOME/themes` when `CODEX_HOME` is set, otherwise `~/.codex/themes`.
- [x] Include activation instructions to restart/open Codex CLI, run `/theme`, preview the Guttenbergovitz variants, and select one.
- [x] Ensure the existing `codex` platform command-line target and interactive install-all flow both copy all six files without altering `config.toml`.
- [x] Exercise the installer against a temporary `CODEX_HOME` directory and confirm it copies all six files there; confirm the default path resolves to `~/.codex/themes` when `CODEX_HOME` is absent.

```bash
temp_codex_home="$(mktemp -d)"
CODEX_HOME="$temp_codex_home" python3 scripts/install_theme.py codex
test "$(find "$temp_codex_home/themes" -maxdepth 1 -name '*.tmTheme' | wc -l | tr -d ' ')" = 6
env -u CODEX_HOME python3 -c 'import scripts.install_theme as installer; assert installer.PLATFORMS["21"]["dest_dir"].name == "themes"; assert installer.PLATFORMS["21"]["dest_dir"].parent.name == ".codex"'
rm -rf "$temp_codex_home"
```

## Task 4: Document the port and release

**Files:** `codex/README.md`, `README.md`, `CONTRIBUTING.md`, `CHANGELOG.md`, `vscode/package.json`

- [x] Document manual copy and installer paths, `CODEX_HOME` behavior, `/theme` activation, all six variant names, and that `.tmTheme` affects syntax coloring while terminal theme controls general TUI colors.
- [x] Add Codex CLI under AI Tools in the root ports table, update the supported port count from 20 to 21, and include Codex generation in development/contributor documentation.
- [x] Add a `1.7.0` changelog entry dated `2026-12-10` describing the Codex CLI port, generator, installer, documentation, and validation coverage.
- [x] Update `vscode/package.json` version from `1.6.2` to `1.7.0` to keep the repository's published theme package version aligned with the minor release.

## Task 5: Wire workflow triggers and review generated diff

**Files:** `.github/workflows/validate-themes.yml`, all files above

- [x] Add `codex/**` to the consistency workflow's push and pull-request path filters.
- [x] Run `python3 scripts/generate_themes.py`, `make validate`, `make check.palette`, and the plist parsing command from Task 2.
- [x] Run the generator a second time and confirm the six generated files are byte-for-byte unchanged.
- [x] Review the final diff to ensure only the Codex port, validation/installer/docs, workflow, and release metadata changed.
