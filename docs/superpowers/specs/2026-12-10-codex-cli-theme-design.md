# Codex CLI Theme Design

## Goal

Add a first-class Guttenbergovitz theme port for OpenAI Codex CLI's terminal UI, following the repository's existing palette, generator, installer, documentation, and validation conventions.

## User experience

- Provide six selectable variants: Dark, Light, Royal, Monochrome, Light Monochrome, and Royal Monochrome.
- Install the variants under `$CODEX_HOME/themes` when `CODEX_HOME` is set, and under `~/.codex/themes` otherwise.
- Let users select an installed variant from Codex CLI's `/theme` picker. Document manual installation and selection as well as the repository installer command.
- Explain that Codex CLI's custom `.tmTheme` controls syntax highlighting; terminal background and general TUI colors remain controlled by the terminal theme.

## Implementation shape

- Add a `codex` port directory with a README and six generated `.tmTheme` files.
- Generate TextMate plist themes from `palette.json` in `scripts/generate_themes.py`, mapping the palette's background, foreground, and semantic colors to standard TextMate scopes. Keep comments italic, consistent with the other ports.
- Register Codex CLI in `scripts/install_theme.py`, including all six variant files and support for the installer's existing platform and variant selection flows.
- Add the generated files to palette checks and consistency validation, and add syntax/structure validation to CI.
- Update the root README's platform overview and port count, and add the generator/port to contributor documentation where applicable.

## Versioning and release notes

Adding a supported platform is a backwards-compatible feature and therefore a minor SemVer increment. Record the Codex CLI port and its generator, installer, documentation, and validation support in the changelog, and align the repository's published extension version metadata with `1.7.0`. This work prepares release metadata only; it does not publish artifacts, create a tag, or deploy a release.

## Validation

- Regenerate the Codex themes and confirm generated files are stable.
- Parse every `.tmTheme` plist and verify the six expected variants and names exist.
- Confirm all theme colors come from `palette.json` and the consistency validator accepts the port.
- Check installer registration, destination selection (`CODEX_HOME` override and default), and documented `/theme` selection instructions.
- Run the repository's existing validation and CI checks for the updated theme inventory.

## Out of scope

- Changing the terminal's own color scheme or Codex CLI interface colors beyond syntax highlighting.
- Publishing a release or installing files into the maintainer's personal Codex configuration as part of implementation.
