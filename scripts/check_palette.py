#!/usr/bin/env python3
import json
import re
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]

FILES = [
    # VS Code
    ROOT / "vscode/themes/guttenbergovitz-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-light-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-royal-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-como-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-como-monochrome-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-monochrome-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-light-monochrome-color-theme.json",
    ROOT / "vscode/themes/guttenbergovitz-royal-monochrome-color-theme.json",
    # JetBrains
    ROOT / "jetbrains/Guttenbergovitz.icls",
    ROOT / "jetbrains/Guttenbergovitz-Light.icls",
    ROOT / "jetbrains/Guttenbergovitz-Royal.icls",
    ROOT / "jetbrains/Guttenbergovitz-Como.icls",
    ROOT / "jetbrains/Guttenbergovitz-Como-Monochrome.icls",
    ROOT / "jetbrains/Guttenbergovitz-Monochrome.icls",
    ROOT / "jetbrains/Guttenbergovitz-Light-Monochrome.icls",
    ROOT / "jetbrains/Guttenbergovitz-Royal-Monochrome.icls",
    # Vim/Neovim
    ROOT / "vim/colors/guttenbergovitz.vim",
    ROOT / "lua/guttenbergovitz/init.lua",
    # Helix
    ROOT / "helix/guttenbergovitz.toml",
    ROOT / "helix/guttenbergovitz-light.toml",
    ROOT / "helix/guttenbergovitz-royal.toml",
    ROOT / "helix/guttenbergovitz-como.toml",
    ROOT / "helix/guttenbergovitz-como-monochrome.toml",
    ROOT / "helix/guttenbergovitz-monochrome.toml",
    ROOT / "helix/guttenbergovitz-light-monochrome.toml",
    ROOT / "helix/guttenbergovitz-royal-monochrome.toml",
    # Zed
    ROOT / "zed/guttenbergovitz.json",
    # Terminals
    ROOT / "kitty/guttenbergovitz.conf",
    ROOT / "kitty/guttenbergovitz-light.conf",
    ROOT / "kitty/guttenbergovitz-royal.conf",
    ROOT / "kitty/guttenbergovitz-como.conf",
    ROOT / "kitty/guttenbergovitz-como-monochrome.conf",
    ROOT / "kitty/guttenbergovitz-monochrome.conf",
    ROOT / "kitty/guttenbergovitz-light-monochrome.conf",
    ROOT / "kitty/guttenbergovitz-royal-monochrome.conf",
    ROOT / "ghostty/guttenbergovitz",
    ROOT / "ghostty/guttenbergovitz-light",
    ROOT / "ghostty/guttenbergovitz-royal",
    ROOT / "ghostty/guttenbergovitz-como",
    ROOT / "ghostty/guttenbergovitz-como-monochrome",
    ROOT / "ghostty/guttenbergovitz-monochrome",
    ROOT / "ghostty/guttenbergovitz-light-monochrome",
    ROOT / "ghostty/guttenbergovitz-royal-monochrome",
    ROOT / "warp/guttenbergovitz.yaml",
    ROOT / "warp/guttenbergovitz-light.yaml",
    ROOT / "warp/guttenbergovitz-royal.yaml",
    ROOT / "warp/guttenbergovitz-como.yaml",
    ROOT / "warp/guttenbergovitz-como-monochrome.yaml",
    ROOT / "warp/guttenbergovitz-monochrome.yaml",
    ROOT / "warp/guttenbergovitz-light-monochrome.yaml",
    ROOT / "warp/guttenbergovitz-royal-monochrome.yaml",
    ROOT / "zellij/guttenbergovitz.kdl",
    ROOT / "zellij/guttenbergovitz-light.kdl",
    ROOT / "zellij/guttenbergovitz-royal.kdl",
    ROOT / "zellij/guttenbergovitz-como.kdl",
    ROOT / "zellij/guttenbergovitz-como-monochrome.kdl",
    ROOT / "zellij/guttenbergovitz-monochrome.kdl",
    ROOT / "zellij/guttenbergovitz-light-monochrome.kdl",
    ROOT / "zellij/guttenbergovitz-royal-monochrome.kdl",
    ROOT / "iterm/Guttenbergovitz.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Light.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Royal.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Como.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Como-Monochrome.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Monochrome.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Light-Monochrome.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Royal-Monochrome.itermcolors",
    # TUI Apps
    ROOT / "herdr/guttenbergovitz.toml",
    ROOT / "herdr/guttenbergovitz-light.toml",
    ROOT / "herdr/guttenbergovitz-royal.toml",
    ROOT / "herdr/guttenbergovitz-como.toml",
    ROOT / "herdr/guttenbergovitz-como-monochrome.toml",
    ROOT / "herdr/guttenbergovitz-monochrome.toml",
    ROOT / "herdr/guttenbergovitz-light-monochrome.toml",
    ROOT / "herdr/guttenbergovitz-royal-monochrome.toml",
    ROOT / "pi/guttenbergovitz.json",
    ROOT / "pi/guttenbergovitz-light.json",
    ROOT / "pi/guttenbergovitz-royal.json",
    ROOT / "pi/guttenbergovitz-como.json",
    ROOT / "pi/guttenbergovitz-como-monochrome.json",
    ROOT / "pi/guttenbergovitz-monochrome.json",
    ROOT / "pi/guttenbergovitz-light-monochrome.json",
    ROOT / "pi/guttenbergovitz-royal-monochrome.json",
    ROOT / "opencode/guttenbergovitz.json",
    ROOT / "opencode/guttenbergovitz-royal.json",
    ROOT / "opencode/guttenbergovitz-como.json",
    ROOT / "opencode/guttenbergovitz-como-monochrome.json",
    ROOT / "opencode/guttenbergovitz-monochrome.json",
    ROOT / "opencode/guttenbergovitz-royal-monochrome.json",
    ROOT / "kiro-cli/guttenbergovitz.json",
    # Codex CLI
    ROOT / "codex/guttenbergovitz.tmTheme",
    ROOT / "codex/guttenbergovitz-light.tmTheme",
    ROOT / "codex/guttenbergovitz-royal.tmTheme",
    ROOT / "codex/guttenbergovitz-como.tmTheme",
    ROOT / "codex/guttenbergovitz-como-monochrome.tmTheme",
    ROOT / "codex/guttenbergovitz-monochrome.tmTheme",
    ROOT / "codex/guttenbergovitz-light-monochrome.tmTheme",
    ROOT / "codex/guttenbergovitz-royal-monochrome.tmTheme",
    # AI Tools
    ROOT / "claude-code/guttenbergovitz.json",
    ROOT / "claude-code/guttenbergovitz-light.json",
    ROOT / "claude-code/guttenbergovitz-royal.json",
    ROOT / "claude-code/guttenbergovitz-como.json",
    ROOT / "claude-code/guttenbergovitz-como-monochrome.json",
    ROOT / "claude-code/guttenbergovitz-monochrome.json",
    ROOT / "claude-code/guttenbergovitz-light-monochrome.json",
    ROOT / "claude-code/guttenbergovitz-royal-monochrome.json",
    ROOT / "kimi/guttenbergovitz.json",
    ROOT / "kimi/guttenbergovitz-light.json",
    ROOT / "kimi/guttenbergovitz-royal.json",
    ROOT / "kimi/guttenbergovitz-como.json",
    ROOT / "kimi/guttenbergovitz-como-monochrome.json",
    ROOT / "kimi/guttenbergovitz-monochrome.json",
    ROOT / "kimi/guttenbergovitz-light-monochrome.json",
    ROOT / "kimi/guttenbergovitz-royal-monochrome.json",
    # Multiplexers
    ROOT / "tmux/guttenbergovitz.tmux.conf",
    ROOT / "tmux/guttenbergovitz-light.tmux.conf",
    ROOT / "tmux/guttenbergovitz-royal.tmux.conf",
    ROOT / "tmux/guttenbergovitz-como.tmux.conf",
    ROOT / "tmux/guttenbergovitz-como-monochrome.tmux.conf",
    ROOT / "tmux/guttenbergovitz-monochrome.tmux.conf",
    ROOT / "tmux/guttenbergovitz-light-monochrome.tmux.conf",
    ROOT / "tmux/guttenbergovitz-royal-monochrome.tmux.conf",
    # Browsers
    ROOT / "firefox/dark/manifest.json",
    ROOT / "firefox/light/manifest.json",
    ROOT / "firefox/royal/manifest.json",
    ROOT / "firefox/como/manifest.json",
    ROOT / "firefox/como-monochrome/manifest.json",
    ROOT / "firefox/monochrome/manifest.json",
    ROOT / "firefox/light-monochrome/manifest.json",
    ROOT / "firefox/royal-monochrome/manifest.json",
]

HEX_RE = re.compile(r"#[0-9a-fA-F]{6}")
ICLS_HEX_RE = re.compile(r'value="([0-9a-fA-F]{6})"')


def load_palette():
    text = (ROOT / "palette.json").read_text()
    allowed = set()
    for m in HEX_RE.finditer(text):
        allowed.add(m.group(0).lower())
    return allowed


def scan_file(path: Path, allowed: set[str]):
    text = path.read_text(errors="ignore")
    bad = []
    regex = ICLS_HEX_RE if path.suffix == ".icls" else HEX_RE
    for m in regex.finditer(text):
        raw = m.group(1) if path.suffix == ".icls" else m.group(0)
        color = raw.lower() if raw.startswith("#") else f"#{raw.lower()}"
        if color not in allowed:
            bad.append(color)
    return sorted(set(bad))


def main():
    allowed = load_palette()
    any_errors = False
    for f in FILES:
        if not f.exists():
            continue
        bad = scan_file(f, allowed)
        if bad:
            any_errors = True
            rel = f.relative_to(ROOT)
            print(f"[palette-check] {rel}: unknown colors: {', '.join(bad)}")
    if any_errors:
        print("[palette-check] FAILED: found colors outside the allowed palette")
        sys.exit(1)
    else:
        print("[palette-check] OK: all files use allowed colors")


if __name__ == "__main__":
    main()
