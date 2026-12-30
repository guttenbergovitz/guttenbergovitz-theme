#!/usr/bin/env python3
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

# ANSI colors for beautiful terminal output
BOLD = "\033[1m"
GREEN = "\033[32m"
BLUE = "\033[34m"
CYAN = "\033[36m"
YELLOW = "\033[33m"
RED = "\033[31m"
RESET = "\033[0m"

BANNER = f"""{BOLD}{YELLOW}
  ╔══════════════════════════════════════════════════════╗
  ║                GUTTENBERGOVITZ THEME                 ║
  ║                   CLI Installer                      ║
  ╚══════════════════════════════════════════════════════╝{RESET}"""

ROOT = Path(__file__).resolve().parents[1]

# Registry of supported platforms
PLATFORMS = {
    "1": {
        "name": "Helix",
        "dest_dir": Path("~/.config/helix/themes").expanduser(),
        "files": [
            (ROOT / "helix" / "guttenbergovitz.toml", "guttenbergovitz.toml"),
            (
                ROOT / "helix" / "guttenbergovitz-light.toml",
                "guttenbergovitz-light.toml",
            ),
            (
                ROOT / "helix" / "guttenbergovitz-royal.toml",
                "guttenbergovitz-royal.toml",
            ),
        ],
        "instructions": 'Add `theme = "guttenbergovitz"` (or `"guttenbergovitz-light"` / `"guttenbergovitz-royal"` / `"guttenbergovitz-como"` / `"guttenbergovitz-como-monochrome"` / `"guttenbergovitz-monochrome"` / `"guttenbergovitz-light-monochrome"` / `"guttenbergovitz-royal-monochrome"`) to your ~/.config/helix/config.toml',
    },
    "2": {
        "name": "Zed",
        "dest_dir": Path("~/.config/zed/themes").expanduser(),
        "files": [(ROOT / "zed" / "guttenbergovitz.json", "guttenbergovitz.json")],
        "instructions": 'Open Zed, switch themes (`cmd+k cmd+t`) and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "3": {
        "name": "Ghostty",
        "dest_dir": Path("~/.config/ghostty/themes").expanduser(),
        "files": [
            (ROOT / "ghostty" / "guttenbergovitz", "guttenbergovitz"),
            (ROOT / "ghostty" / "guttenbergovitz-light", "guttenbergovitz-light"),
            (ROOT / "ghostty" / "guttenbergovitz-royal", "guttenbergovitz-royal"),
        ],
        "instructions": "Add `theme = guttenbergovitz` (or `guttenbergovitz-light` / `guttenbergovitz-royal` / `guttenbergovitz-como` / `guttenbergovitz-como-monochrome` / `guttenbergovitz-monochrome` / `guttenbergovitz-light-monochrome` / `guttenbergovitz-royal-monochrome`) to your ~/.config/ghostty/config",
    },
    "4": {
        "name": "Kitty",
        "dest_dir": Path("~/.config/kitty/themes").expanduser(),
        "files": [
            (ROOT / "kitty" / "guttenbergovitz.conf", "guttenbergovitz.conf"),
            (
                ROOT / "kitty" / "guttenbergovitz-light.conf",
                "guttenbergovitz-light.conf",
            ),
            (
                ROOT / "kitty" / "guttenbergovitz-royal.conf",
                "guttenbergovitz-royal.conf",
            ),
        ],
        "instructions": "Add `include themes/guttenbergovitz.conf` (or the `-light`, `-royal`, `-como`, `-como-monochrome`, `-monochrome`, `-light-monochrome`, or `-royal-monochrome` file) to your ~/.config/kitty/kitty.conf",
    },
    "5": {
        "name": "Zellij",
        "dest_dir": Path("~/.config/zellij/themes").expanduser(),
        "files": [
            (ROOT / "zellij" / "guttenbergovitz.kdl", "guttenbergovitz.kdl"),
            (
                ROOT / "zellij" / "guttenbergovitz-light.kdl",
                "guttenbergovitz-light.kdl",
            ),
            (
                ROOT / "zellij" / "guttenbergovitz-royal.kdl",
                "guttenbergovitz-royal.kdl",
            ),
        ],
        "instructions": 'Add `theme "guttenbergovitz"` (or `guttenbergovitz-light` / `guttenbergovitz-royal` / `guttenbergovitz-como` / `guttenbergovitz-como-monochrome` / `guttenbergovitz-monochrome` / `guttenbergovitz-light-monochrome` / `guttenbergovitz-royal-monochrome`) to your ~/.config/zellij/config.kdl',
    },
    "6": {
        "name": "Vim",
        "dest_dir": Path("~/.vim/colors").expanduser(),
        "files": [
            (ROOT / "vim" / "colors" / "guttenbergovitz.vim", "guttenbergovitz.vim"),
            (
                ROOT / "vim" / "colors" / "guttenbergovitz-royal.vim",
                "guttenbergovitz-royal.vim",
            ),
        ],
        "instructions": "Open Vim and run `:colorscheme guttenbergovitz` (or `guttenbergovitz-royal`, `guttenbergovitz-como`, `guttenbergovitz-como-monochrome`, `guttenbergovitz-monochrome`, `guttenbergovitz-light-monochrome`, `guttenbergovitz-royal-monochrome`)",
    },
    "7": {
        "name": "Neovim",
        "dest_dir": Path("~/.config/nvim").expanduser(),
        "files": [
            (ROOT / "colors" / "guttenbergovitz.lua", "colors/guttenbergovitz.lua"),
            (
                ROOT / "colors" / "guttenbergovitz-light.lua",
                "colors/guttenbergovitz-light.lua",
            ),
            (
                ROOT / "colors" / "guttenbergovitz-royal.lua",
                "colors/guttenbergovitz-royal.lua",
            ),
            (
                ROOT / "lua" / "guttenbergovitz" / "init.lua",
                "lua/guttenbergovitz/init.lua",
            ),
        ],
        "instructions": "Open Neovim and run `:colorscheme guttenbergovitz` (or `guttenbergovitz-light`, `guttenbergovitz-royal`, `guttenbergovitz-como`, `guttenbergovitz-como-monochrome`, `guttenbergovitz-monochrome`, `guttenbergovitz-light-monochrome`, `guttenbergovitz-royal-monochrome`)\nTo enable italicized comments: `vim.g.guttenbergovitz_italics = true`",
    },
    "8": {
        "name": "VS Code",
        "dest_dir": Path("~/.vscode/extensions/guttenbergovitz").expanduser(),
        "files": [
            (ROOT / "vscode" / "package.json", "package.json"),
            (ROOT / "vscode" / "README.md", "README.md"),
            (ROOT / "vscode" / "assets" / "icon.png", "assets/icon.png"),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-color-theme.json",
                "themes/guttenbergovitz-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-light-color-theme.json",
                "themes/guttenbergovitz-light-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-royal-color-theme.json",
                "themes/guttenbergovitz-royal-color-theme.json",
            ),
        ],
        "instructions": 'Restart VS Code, then switch themes (`cmd+k cmd+t`) and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "9": {
        "name": "Kiro",
        "dest_dir": Path("~/.kiro/extensions/guttenbergovitz").expanduser(),
        "files": [
            (ROOT / "vscode" / "package.json", "package.json"),
            (ROOT / "vscode" / "README.md", "README.md"),
            (ROOT / "vscode" / "assets" / "icon.png", "assets/icon.png"),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-color-theme.json",
                "themes/guttenbergovitz-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-light-color-theme.json",
                "themes/guttenbergovitz-light-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-royal-color-theme.json",
                "themes/guttenbergovitz-royal-color-theme.json",
            ),
        ],
        "instructions": 'Restart Kiro, then switch themes (`cmd+k cmd+t`) and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "10": {
        "name": "Cursor",
        "dest_dir": Path("~/.cursor/extensions/guttenbergovitz").expanduser(),
        "files": [
            (ROOT / "vscode" / "package.json", "package.json"),
            (ROOT / "vscode" / "README.md", "README.md"),
            (ROOT / "vscode" / "assets" / "icon.png", "assets/icon.png"),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-color-theme.json",
                "themes/guttenbergovitz-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-light-color-theme.json",
                "themes/guttenbergovitz-light-color-theme.json",
            ),
            (
                ROOT / "vscode" / "themes" / "guttenbergovitz-royal-color-theme.json",
                "themes/guttenbergovitz-royal-color-theme.json",
            ),
        ],
        "instructions": 'Restart Cursor, then switch themes (`cmd+k cmd+t`) and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "11": {
        "name": "Warp",
        "dest_dir": Path("~/.warp/themes").expanduser(),
        "files": [
            (ROOT / "warp" / "guttenbergovitz.yaml", "guttenbergovitz.yaml"),
            (
                ROOT / "warp" / "guttenbergovitz-light.yaml",
                "guttenbergovitz-light.yaml",
            ),
            (
                ROOT / "warp" / "guttenbergovitz-royal.yaml",
                "guttenbergovitz-royal.yaml",
            ),
        ],
        "instructions": 'Open Warp, navigate to Settings → Appearance → Theme, and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "12": {
        "name": "JetBrains",
        "dest_dir": None,
        "files": [
            (ROOT / "jetbrains" / "Guttenbergovitz.icls", "Guttenbergovitz.icls"),
            (
                ROOT / "jetbrains" / "Guttenbergovitz-Light.icls",
                "Guttenbergovitz-Light.icls",
            ),
            (
                ROOT / "jetbrains" / "Guttenbergovitz-Royal.icls",
                "Guttenbergovitz-Royal.icls",
            ),
        ],
        "instructions": 'Restart your IDE, navigate to Settings → Editor → Color Scheme, and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants\nTo build/install the UI Theme plugin, run: make zip.jetbrains-ui',
    },
    "13": {
        "name": "OpenCode",
        "dest_dir": Path("~/.config/opencode/themes").expanduser(),
        "files": [
            (ROOT / "opencode" / "guttenbergovitz.json", "guttenbergovitz.json"),
            (
                ROOT / "opencode" / "guttenbergovitz-royal.json",
                "guttenbergovitz-royal.json",
            ),
        ],
        "instructions": 'Open OpenCode, then switch themes and select "Guttenbergovitz", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", "Guttenbergovitz Monochrome", or "Guttenbergovitz Royal Monochrome"',
    },
    "14": {
        "name": "Pi",
        "dest_dir": Path("~/.pi/agent/themes").expanduser(),
        "files": [
            (ROOT / "pi" / "guttenbergovitz.json", "guttenbergovitz.json"),
            (ROOT / "pi" / "guttenbergovitz-light.json", "guttenbergovitz-light.json"),
            (ROOT / "pi" / "guttenbergovitz-royal.json", "guttenbergovitz-royal.json"),
        ],
        "instructions": 'Open Pi, run `/settings` and select `guttenbergovitz`, `guttenbergovitz-light`, `guttenbergovitz-royal`, `guttenbergovitz-como`, `guttenbergovitz-como-monochrome`, or a `*-monochrome` variant',
    },
    "15": {
        "name": "Herdr",
        "dest_dir": None,
        "files": [
            (ROOT / "herdr" / "guttenbergovitz.toml", "guttenbergovitz.toml"),
            (
                ROOT / "herdr" / "guttenbergovitz-light.toml",
                "guttenbergovitz-light.toml",
            ),
            (
                ROOT / "herdr" / "guttenbergovitz-royal.toml",
                "guttenbergovitz-royal.toml",
            ),
        ],
        "instructions": "Config updated. Run `herdr server reload-config` (or the installer does it automatically). To switch variants use e.g. `python3 scripts/install_theme.py herdr como`, `... herdr como-monochrome`, `... herdr monochrome`, `... herdr light-monochrome`, or `... herdr royal-monochrome`.",
    },
    "16": {
        "name": "tmux",
        "dest_dir": Path("~/.tmux/themes").expanduser(),
        "files": [
            (ROOT / "tmux" / "guttenbergovitz.tmux.conf", "guttenbergovitz.tmux.conf"),
            (
                ROOT / "tmux" / "guttenbergovitz-light.tmux.conf",
                "guttenbergovitz-light.tmux.conf",
            ),
            (
                ROOT / "tmux" / "guttenbergovitz-royal.tmux.conf",
                "guttenbergovitz-royal.tmux.conf",
            ),
        ],
        "instructions": "Add `source-file ~/.tmux/themes/guttenbergovitz.tmux.conf` (or a Monochrome or Como variant) to your ~/.tmux.conf, then `tmux source-file ~/.tmux.conf`",
    },
    "17": {
        "name": "Claude Code",
        "dest_dir": Path("~/.claude/themes").expanduser(),
        "files": [
            (ROOT / "claude-code" / "guttenbergovitz.json", "guttenbergovitz.json"),
            (
                ROOT / "claude-code" / "guttenbergovitz-light.json",
                "guttenbergovitz-light.json",
            ),
            (
                ROOT / "claude-code" / "guttenbergovitz-royal.json",
                "guttenbergovitz-royal.json",
            ),
        ],
        "instructions": 'Run `/theme` in Claude Code and select "Guttenbergovitz", "Guttenbergovitz Light", "Guttenbergovitz Royal", "Guttenbergovitz Como", "Guttenbergovitz Como Monochrome", or one of the Monochrome variants',
    },
    "18": {
        "name": "Kimi Code",
        "dest_dir": Path("~/.kimi-code/themes").expanduser(),
        "files": [
            (ROOT / "kimi" / "guttenbergovitz.json", "guttenbergovitz.json"),
            (
                ROOT / "kimi" / "guttenbergovitz-light.json",
                "guttenbergovitz-light.json",
            ),
            (
                ROOT / "kimi" / "guttenbergovitz-royal.json",
                "guttenbergovitz-royal.json",
            ),
        ],
        "instructions": 'Run `/theme` in Kimi Code and select a `guttenbergovitz` variant, including the Como, Como Monochrome, and Monochrome files\nAlternatively, set `theme = "guttenbergovitz"` in ~/.kimi-code/tui.toml',
    },
    "19": {
        "name": "iTerm",
        "dest_dir": None,
        "files": [
            (
                ROOT / "iterm" / "Guttenbergovitz.itermcolors",
                "Guttenbergovitz.itermcolors",
            ),
            (
                ROOT / "iterm" / "Guttenbergovitz-Light.itermcolors",
                "Guttenbergovitz-Light.itermcolors",
            ),
            (
                ROOT / "iterm" / "Guttenbergovitz-Royal.itermcolors",
                "Guttenbergovitz-Royal.itermcolors",
            ),
        ],
        "instructions": "Open iTerm2 → Preferences → Profiles → Colors → Color Presets → Import, then select the .itermcolors file (including `Guttenbergovitz-Como.itermcolors` and `Guttenbergovitz-Como-Monochrome.itermcolors`)",
    },
    "20": {
        "name": "Kiro CLI",
        "dest_dir": Path("~/.kiro/themes").expanduser(),
        "files": [
            (
                ROOT / "kiro-cli" / "guttenbergovitz.json",
                "guttenbergovitz.json",
            ),
        ],
        "instructions": "Enable custom themes with `export KIRO_ENABLED_FEATURES='[\"themes_v2\"]'`, then run `kiro-cli _ theme set guttenbergovitz dark` (or `light`, `royal`, `como`, `como-monochrome`, `monochrome`, `light-monochrome`, `royal-monochrome`). See kiro-cli/README.md.",
    },
    "21": {
        "name": "Codex CLI",
        "aliases": ("codex",),
        "dest_dir": Path(os.environ.get("CODEX_HOME") or "~/.codex").expanduser()
        / "themes",
        "files": [
            (
                ROOT / "codex" / "guttenbergovitz.tmTheme",
                "guttenbergovitz.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-light.tmTheme",
                "guttenbergovitz-light.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-royal.tmTheme",
                "guttenbergovitz-royal.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-como.tmTheme",
                "guttenbergovitz-como.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-como-monochrome.tmTheme",
                "guttenbergovitz-como-monochrome.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-monochrome.tmTheme",
                "guttenbergovitz-monochrome.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-light-monochrome.tmTheme",
                "guttenbergovitz-light-monochrome.tmTheme",
            ),
            (
                ROOT / "codex" / "guttenbergovitz-royal-monochrome.tmTheme",
                "guttenbergovitz-royal-monochrome.tmTheme",
            ),
        ],
        "instructions": 'Start Codex CLI, run `/theme`, and select one of the Guttenbergovitz variants. Themes style code blocks and diffs; terminal colors control the rest of the TUI.',
    },
}


# Add monochrome and Como variants to every platform whose theme files are separate.
EXTRA_SUFFIXES = ("monochrome", "light-monochrome", "royal-monochrome", "como", "como-monochrome")
MONO_FILE_SPECS = {
    "1": ("helix", "guttenbergovitz{suffix}.toml", "guttenbergovitz{suffix}.toml"),
    "3": ("ghostty", "guttenbergovitz{suffix}", "guttenbergovitz{suffix}"),
    "4": ("kitty", "guttenbergovitz{suffix}.conf", "guttenbergovitz{suffix}.conf"),
    "5": ("zellij", "guttenbergovitz{suffix}.kdl", "guttenbergovitz{suffix}.kdl"),
    "6": ("vim/colors", "guttenbergovitz{suffix}.vim", "guttenbergovitz{suffix}.vim"),
    "8": (
        "vscode/themes",
        "guttenbergovitz{suffix}-color-theme.json",
        "themes/guttenbergovitz{suffix}-color-theme.json",
    ),
    "9": (
        "vscode/themes",
        "guttenbergovitz{suffix}-color-theme.json",
        "themes/guttenbergovitz{suffix}-color-theme.json",
    ),
    "10": (
        "vscode/themes",
        "guttenbergovitz{suffix}-color-theme.json",
        "themes/guttenbergovitz{suffix}-color-theme.json",
    ),
    "11": ("warp", "guttenbergovitz{suffix}.yaml", "guttenbergovitz{suffix}.yaml"),
    "12": ("jetbrains", "Guttenbergovitz{suffix}.icls", "Guttenbergovitz{suffix}.icls"),
    "13": ("opencode", "guttenbergovitz{suffix}.json", "guttenbergovitz{suffix}.json"),
    "14": ("pi", "guttenbergovitz{suffix}.json", "guttenbergovitz{suffix}.json"),
    "15": ("herdr", "guttenbergovitz{suffix}.toml", "guttenbergovitz{suffix}.toml"),
    "16": (
        "tmux",
        "guttenbergovitz{suffix}.tmux.conf",
        "guttenbergovitz{suffix}.tmux.conf",
    ),
    "17": (
        "claude-code",
        "guttenbergovitz{suffix}.json",
        "guttenbergovitz{suffix}.json",
    ),
    "18": ("kimi", "guttenbergovitz{suffix}.json", "guttenbergovitz{suffix}.json"),
}

# Display suffixes used by the hand-written JetBrains and iTerm filenames.
MONO_DISPLAY_SUFFIX = {
    "como": "Como",
    "como-monochrome": "Como-Monochrome",
    "monochrome": "Monochrome",
    "light-monochrome": "Light-Monochrome",
    "royal-monochrome": "Royal-Monochrome",
}

for _key, (_src_dir, _src_fmt, _dst_fmt) in MONO_FILE_SPECS.items():
    _files = PLATFORMS[_key]["files"]
    for _mono in EXTRA_SUFFIXES:
        if _key == "13" and _mono == "light-monochrome":
            # OpenCode's standard monochrome file already contains both
            # dark and light slots, so there is no separate light-only file.
            continue
        _suffix = f"-{_mono}"
        if _key == "12":
            _suffix = f"-{MONO_DISPLAY_SUFFIX[_mono]}"
        _files.append(
            (
                ROOT / _src_dir / _src_fmt.format(suffix=_suffix),
                _dst_fmt.format(suffix=_suffix),
            )
        )

# Neovim wrapper files and iTerm presets need their own names.
for _mono in EXTRA_SUFFIXES:
    PLATFORMS["7"]["files"].append(
        (
            ROOT / "colors" / f"guttenbergovitz-{_mono}.lua",
            f"colors/guttenbergovitz-{_mono}.lua",
        )
    )
    PLATFORMS["19"]["files"].append(
        (
            ROOT
            / "iterm"
            / f"Guttenbergovitz-{MONO_DISPLAY_SUFFIX[_mono]}.itermcolors",
            f"Guttenbergovitz-{MONO_DISPLAY_SUFFIX[_mono]}.itermcolors",
        )
    )


def clear_screen():
    os.system("clear" if os.name == "posix" else "cls")


def print_success(message):
    print(f"{GREEN}✔ {message}{RESET}")


def print_info(message):
    print(f"{BLUE}ℹ {message}{RESET}")


def print_warning(message):
    print(f"{YELLOW}⚠ {message}{RESET}")


def print_error(message):
    print(f"{RED}✘ {message}{RESET}")


def find_jetbrains_dirs():
    """Scan standard locations for installed JetBrains IDE configuration folders."""
    jb_base = Path("~/Library/Application Support/JetBrains").expanduser()
    if not jb_base.exists():
        return []

    dirs = []
    for p in jb_base.iterdir():
        if p.is_dir() and not p.name.startswith("."):
            dirs.append(p)
    return dirs


def merge_herdr_theme(config_path: Path, fragment_path: Path) -> None:
    """Merge the [theme.custom] block from a Herdr theme fragment into config.toml.

    Replaces an existing [theme.custom] table in place (idempotent) or appends
    it when missing. The [theme] name is set only if no [theme] table exists.
    """
    fragment = fragment_path.read_text()

    # Extract the body right after the [theme.custom] section header
    m = re.search(r"(?m)^\[theme\.custom\]\s*$", fragment)
    if not m:
        raise ValueError(f"No [theme.custom] section in {fragment_path}")
    custom_body = fragment[m.end() :].strip().splitlines()
    new_block = ["[theme.custom]"] + [line for line in custom_body if line.strip()]

    theme_name = None
    m = re.search(r'^name\s*=\s*"([^"]+)"', fragment, re.M)
    if m:
        theme_name = m.group(1)

    if config_path.exists():
        lines = config_path.read_text().splitlines()
    else:
        lines = []

    custom_start = None
    custom_end = len(lines)
    for i, line in enumerate(lines):
        if re.match(r"^\s*\[theme\.custom\]\s*$", line):
            custom_start = i
            continue
        if custom_start is not None and i > custom_start and re.match(r"^\s*\[", line):
            custom_end = i
            break

    if custom_start is not None:
        lines[custom_start:custom_end] = new_block
    else:
        if lines:
            lines.append("")
        lines.extend(new_block)

    if theme_name and not any(re.match(r"^\s*\[theme\]\s*$", l) for l in lines):
        lines.extend(["", "[theme]", f'name = "{theme_name}"'])

    config_path.parent.mkdir(parents=True, exist_ok=True)
    config_path.write_text("\n".join(lines) + "\n")


def install_platform(key, variant=None):
    platform = PLATFORMS[key]
    name = platform["name"]
    dest_dir = platform["dest_dir"]
    files = platform["files"]

    print(f"\n{BOLD}{CYAN}Installing theme for: {name}...{RESET}")

    try:
        if name == "Herdr":
            variant = (variant or "dark").lower()
            if variant not in (
                "dark",
                "light",
                "royal",
                "como",
                "monochrome",
                "light-monochrome",
                "royal-monochrome",
                "como-monochrome",
            ):
                print_error(
                    f"Unknown Herdr variant: {variant} (expected 'dark', 'light', 'royal', 'como', 'como-monochrome', 'monochrome', 'light-monochrome', or 'royal-monochrome')"
                )
                return
            config_path = Path("~/.config/herdr/config.toml").expanduser()
            frag_idx = {
                "dark": 0,
                "light": 1,
                "royal": 2,
                "monochrome": 3,
                "light-monochrome": 4,
                "royal-monochrome": 5,
                "como": 6,
                "como-monochrome": 7,
            }[variant]
            merge_herdr_theme(config_path, files[frag_idx][0])
            print_success(f"{name}: Installed successfully! ({config_path}, {variant})")
            print(f"{BOLD}Activation:{RESET} {platform['instructions']}")
            result = subprocess.run(
                ["herdr", "server", "reload-config"], capture_output=True, text=True
            )
            if result.returncode == 0 and '"status":"applied"' in result.stdout:
                print_success("Herdr config reloaded, theme is active.")
            else:
                print_warning(
                    "Could not reload the running Herdr server (is it running?). "
                    "Reload manually with `herdr server reload-config`."
                )
            return

        if name == "iTerm":
            print_info("iTerm2 themes must be imported manually via Color Presets.")
            print(f"{BOLD}Files:{RESET}")
            for src, _ in files:
                print(f"  {src}")
            print(f"{BOLD}Activation:{RESET} {platform['instructions']}")
            return

        if name == "JetBrains":
            jb_dirs = find_jetbrains_dirs()
            if not jb_dirs:
                print_warning(
                    "No active JetBrains IDE configuration directories found under ~/Library/Application Support/JetBrains/"
                )
                print_info(
                    "Please import the scheme manually inside your IDE using File -> Settings -> Editor -> Color Scheme -> Import Scheme."
                )
                return

            for jb_dir in jb_dirs:
                colors_dir = jb_dir / "colors"
                colors_dir.mkdir(parents=True, exist_ok=True)
                for src, rel_dest in files:
                    dest = colors_dir / rel_dest
                    shutil.copy2(src, dest)
                    print_success(f"Copied to {jb_dir.name}: {src.name} -> {dest}")

            print_success(
                f"{name}: Installed successfully on {len(jb_dirs)} IDE directories!"
            )
            print(f"{BOLD}Activation:{RESET} {platform['instructions']}")
            return

        # Check and create directory if needed
        if not dest_dir.exists():
            dest_dir.mkdir(parents=True, exist_ok=True)
            print_info(f"Created directory: {dest_dir}")

        for src, rel_dest in files:
            dest = dest_dir / rel_dest

            # Ensure nested subdirectories are created (for Neovim colors/ and lua/)
            dest.parent.mkdir(parents=True, exist_ok=True)

            shutil.copy2(src, dest)
            print_success(f"Copied: {src.name} -> {dest}")

        print_success(f"{name}: Installed successfully!")
        print(f"{BOLD}Activation:{RESET} {platform['instructions']}")
    except Exception as e:
        print_error(f"Error during installation of {name}: {e}")


def main():
    clear_screen()
    print(BANNER)

    # If platform arguments are passed via command line
    if len(sys.argv) > 1:
        targets = sys.argv[1:]
        # Map target names to registry keys
        name_to_key = {}
        for key, platform in PLATFORMS.items():
            name_to_key[platform["name"].lower()] = key
            for alias in platform.get("aliases", ()):
                name_to_key[alias] = key

        i = 0
        while i < len(targets):
            target = targets[i]
            key = name_to_key.get(target.lower())
            if key:
                variant = None
                if (
                    target.lower() == "herdr"
                    and i + 1 < len(targets)
                    and targets[i + 1].lower()
                    in (
                        "dark",
                        "light",
                        "royal",
                        "como",
                        "monochrome",
                        "light-monochrome",
                        "royal-monochrome",
                        "como-monochrome",
                    )
                ):
                    variant = targets[i + 1]
                    i += 1
                install_platform(key, variant)
            else:
                print_error(f"Unknown platform: {target}")
                print(
                    f"Available platforms: {', '.join(p['name'] for p in PLATFORMS.values())}"
                )
            i += 1
        return

    # Interactive mode
    while True:
        print(f"\nSelect editors/terminals to install the theme for:")
        for key, p in PLATFORMS.items():
            dest_label = (
                p["dest_dir"] if p["dest_dir"] is not None else "manual / config merge"
            )
            print(f"  {BOLD}{key}{RESET}. {p['name']} ({dest_label})")
        print(f"  {BOLD}A{RESET}. Install for all")
        print(f"  {BOLD}Q{RESET}. Quit")

        choice = input(f"\nEnter numbers (e.g. 1 3 4), 'A' or 'Q': ").strip().upper()

        if choice == "Q":
            print("Installation aborted.")
            break
        elif choice == "A":
            for key in sorted(PLATFORMS.keys(), key=int):
                install_platform(key)
            break
        elif choice:
            keys = choice.split()
            valid_keys = [k for k in keys if k in PLATFORMS]
            if not valid_keys:
                print_error("Invalid choice. Please try again.")
                continue
            for key in valid_keys:
                if key == "15":
                    variant = (
                        input(
                            "Herdr variant (dark/light/royal/como/como-monochrome/monochrome/light-monochrome/royal-monochrome, default dark): "
                        )
                        .strip()
                        .lower()
                        or "dark"
                    )
                    install_platform(key, variant)
                else:
                    install_platform(key)
            break


if __name__ == "__main__":
    main()
