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
    # JetBrains
    ROOT / "jetbrains/Guttenbergovitz.icls",
    ROOT / "jetbrains/Guttenbergovitz-Light.icls",
    ROOT / "jetbrains/Guttenbergovitz-Royal.icls",
    # Vim/Neovim
    ROOT / "vim/colors/guttenbergovitz.vim",
    ROOT / "lua/guttenbergovitz/init.lua",
    # Helix
    ROOT / "helix/guttenbergovitz.toml",
    ROOT / "helix/guttenbergovitz-light.toml",
    ROOT / "helix/guttenbergovitz-royal.toml",
    # Zed
    ROOT / "zed/guttenbergovitz.json",
    # Terminals
    ROOT / "kitty/guttenbergovitz.conf",
    ROOT / "kitty/guttenbergovitz-light.conf",
    ROOT / "kitty/guttenbergovitz-royal.conf",
    ROOT / "ghostty/guttenbergovitz",
    ROOT / "ghostty/guttenbergovitz-light",
    ROOT / "ghostty/guttenbergovitz-royal",
    ROOT / "warp/guttenbergovitz.yaml",
    ROOT / "warp/guttenbergovitz-light.yaml",
    ROOT / "warp/guttenbergovitz-royal.yaml",
    ROOT / "zellij/guttenbergovitz.kdl",
    ROOT / "zellij/guttenbergovitz-light.kdl",
    ROOT / "zellij/guttenbergovitz-royal.kdl",
    ROOT / "iterm/Guttenbergovitz.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Light.itermcolors",
    ROOT / "iterm/Guttenbergovitz-Royal.itermcolors",
    # TUI Apps
    ROOT / "herdr/guttenbergovitz.toml",
    ROOT / "herdr/guttenbergovitz-light.toml",
    ROOT / "herdr/guttenbergovitz-royal.toml",
    ROOT / "pi/guttenbergovitz.json",
    ROOT / "pi/guttenbergovitz-light.json",
    ROOT / "pi/guttenbergovitz-royal.json",
    ROOT / "opencode/guttenbergovitz.json",
    ROOT / "opencode/guttenbergovitz-royal.json",
    ROOT / "kiro-cli/guttenbergovitz.json",
    # AI Tools
    ROOT / "claude-code/guttenbergovitz.json",
    ROOT / "claude-code/guttenbergovitz-light.json",
    ROOT / "claude-code/guttenbergovitz-royal.json",
    ROOT / "kimi/guttenbergovitz.json",
    ROOT / "kimi/guttenbergovitz-light.json",
    ROOT / "kimi/guttenbergovitz-royal.json",
    # Multiplexers
    ROOT / "tmux/guttenbergovitz.tmux.conf",
    ROOT / "tmux/guttenbergovitz-light.tmux.conf",
    ROOT / "tmux/guttenbergovitz-royal.tmux.conf",
    # Browsers
    ROOT / "firefox/dark/manifest.json",
    ROOT / "firefox/light/manifest.json",
    ROOT / "firefox/royal/manifest.json",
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
