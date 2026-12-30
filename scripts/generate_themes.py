#!/usr/bin/env python3
"""
Unified theme generator from palette.json.
Generates terminal themes (Kitty, Ghostty, Warp, Zellij, iTerm), Codex CLI
TextMate themes, and editor templates (VS Code, Cursor, Kiro, Zed) for every
palette variant.
"""

import copy
import json
import plistlib
import re
from pathlib import Path
from typing import Mapping, TypedDict
from uuid import NAMESPACE_URL, uuid5

ROOT = Path(__file__).resolve().parents[1]
PALETTE_FILE = ROOT / "palette.json"
TEMPLATES_DIR = ROOT / "templates"

VARIANTS = (
    "dark",
    "light",
    "royal",
    "como",
    "monochrome",
    "light-monochrome",
    "royal-monochrome",
    "como-monochrome",
)


def variant_suffix(variant: str) -> str:
    """Return the filename suffix for a palette variant."""
    return "" if variant == "dark" else f"-{variant}"


def variant_name(variant: str) -> str:
    """Return the human-readable theme name for a palette variant."""
    return {
        "dark": "Guttenbergovitz",
        "light": "Guttenbergovitz Light",
        "royal": "Guttenbergovitz Royal",
        "como": "Guttenbergovitz Como",
        "monochrome": "Guttenbergovitz Monochrome",
        "light-monochrome": "Guttenbergovitz Light Monochrome",
        "royal-monochrome": "Guttenbergovitz Royal Monochrome",
        "como-monochrome": "Guttenbergovitz Como Monochrome",
    }[variant]


def is_light(variant: str) -> bool:
    """Royal and Monochrome are dark-like; Light variants use light UI semantics."""
    return variant in ("light", "light-monochrome")


def template_variant(variant: str) -> str:
    """Return the base palette variant whose editor template best fits the variant."""
    if variant in ("light", "light-monochrome"):
        return "light"
    if variant in ("royal", "royal-monochrome"):
        return "royal"
    return "dark"


class TextMateSettings(TypedDict, total=False):
    """Color and style values for one TextMate scope rule."""

    background: str
    foreground: str
    fontStyle: str


class TextMateDefaults(TypedDict):
    """Default foreground and background for a TextMate theme."""

    settings: TextMateSettings


class TextMateScopeRule(TypedDict):
    """A TextMate scope selector and its style values."""

    scope: tuple[str, ...]
    settings: TextMateSettings


# plist templates for iTerm colors generation
ITERM_HEADER = """<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
"""

ITERM_FOOTER = """
</dict>
</plist>
"""


def hex_to_rgb_f(c: str):
    """Convert hex string (e.g. #ff0000) to float RGB tuple."""
    c = c.lstrip("#")
    r = int(c[0:2], 16) / 255.0
    g = int(c[2:4], 16) / 255.0
    b = int(c[4:6], 16) / 255.0
    return r, g, b


def iterm_color_block(key: str, hex_color: str) -> str:
    """Generate a single color entry for iTerm plist format."""
    r, g, b = hex_to_rgb_f(hex_color)
    return f"""\t<key>{key}</key>
\t<dict>
\t\t<key>Alpha Component</key>
\t\t<real>1</real>
\t\t<key>Blue Component</key>
\t\t<real>{b:.9f}</real>
\t\t<key>Color Space</key>
\t\t<string>srgb</string>
\t\t<key>Green Component</key>
\t\t<real>{g:.9f}</real>
\t\t<key>Red Component</key>
\t\t<real>{r:.9f}</real>
\t</dict>
"""


def generate_kitty(palette: dict, variant: str) -> str:
    """Generate theme contents for Kitty terminal configuration."""
    base = palette[variant]["base"]
    ansi = palette[variant]["terminal"]["ansi"]
    ansi_bright = palette[variant]["terminal"]["ansi_bright"]
    ui = palette[variant]["ui"]
    accents = palette[variant]["accents"]

    inactive_tab_bg = base["bg_dark"] if is_light(variant) else ansi["black"]
    inactive_tab_fg = base["fg"] if is_light(variant) else base["fg_dim"]
    active_tab_bg = base["fg"]
    active_tab_fg = base["bg"]

    return f"""# Guttenbergovitz theme for Kitty terminal ({variant} variant)
# Inspired by vintage printing and jazz aesthetics

# Base colors
foreground {base["fg"]}
background {base["bg"]}
selection_foreground {base["bg"]}
selection_background {ui["selection"]}
cursor {ui["cursor"]}
cursor_text_color {base["bg"]}

# Black
color0 {ansi["black"]}
color8 {ansi_bright["black"]}

# Red
color1 {ansi["red"]}
color9 {ansi_bright["red"]}

# Green
color2  {ansi["green"]}
color10 {ansi_bright["green"]}

# Yellow
color3  {ansi["yellow"]}
color11 {ansi_bright["yellow"]}

# Blue
color4  {ansi["blue"]}
color12 {ansi_bright["blue"]}

# Magenta
color5  {ansi["magenta"]}
color13 {ansi_bright["magenta"]}

# Cyan
color6  {ansi["cyan"]}
color14 {ansi_bright["cyan"]}

# White
color7  {ansi["white"]}
color15 {ansi_bright["white"]}

# URL underline color when hovering with mouse
url_color {accents["green"]}

# Border colors
active_border_color {ui["cursor"]}
inactive_border_color {ui["border"]}

# Tab bar colors
active_tab_foreground {active_tab_fg}
active_tab_background {active_tab_bg}
inactive_tab_foreground {inactive_tab_fg}
inactive_tab_background {inactive_tab_bg}
"""


def generate_ghostty(palette: dict, variant: str) -> str:
    """Generate configuration content for Ghostty terminal."""
    base = palette[variant]["base"]
    ansi = palette[variant]["terminal"]["ansi"]
    ansi_bright = palette[variant]["terminal"]["ansi_bright"]
    ui = palette[variant]["ui"]

    return f"""# Guttenbergovitz theme for Ghostty terminal ({variant} variant)
background = {base["bg"]}
foreground = {base["fg"]}
cursor-color = {ui["cursor"]}
selection-background = {ui["selection"]}
selection-foreground = {base["bg"]}

palette = 0={ansi["black"]}
palette = 1={ansi["red"]}
palette = 2={ansi["green"]}
palette = 3={ansi["yellow"]}
palette = 4={ansi["blue"]}
palette = 5={ansi["magenta"]}
palette = 6={ansi["cyan"]}
palette = 7={ansi["white"]}
palette = 8={ansi_bright["black"]}
palette = 9={ansi_bright["red"]}
palette = 10={ansi_bright["green"]}
palette = 11={ansi_bright["yellow"]}
palette = 12={ansi_bright["blue"]}
palette = 13={ansi_bright["magenta"]}
palette = 14={ansi_bright["cyan"]}
palette = 15={ansi_bright["white"]}
"""


def generate_warp(palette: dict, variant: str) -> str:
    """Generate configuration content for Warp terminal."""
    base = palette[variant]["base"]
    ansi = palette[variant]["terminal"]["ansi"]
    ansi_bright = palette[variant]["terminal"]["ansi_bright"]
    accents = palette[variant]["accents"]

    details = "lighter" if is_light(variant) else "darker"

    return f"""name: "{variant_name(variant)}"
accent: "{accents["orange"]}"
background: "{base["bg"]}"
cursor: "{base["fg"]}"
details: {details}
foreground: "{base["fg"]}"
terminal_colors:
  bright:
    black: "{ansi_bright["black"]}"
    blue: "{ansi_bright["blue"]}"
    cyan: "{ansi_bright["cyan"]}"
    green: "{ansi_bright["green"]}"
    magenta: "{ansi_bright["magenta"]}"
    red: "{ansi_bright["red"]}"
    white: "{ansi_bright["white"]}"
    yellow: "{ansi_bright["yellow"]}"
  normal:
    black: "{ansi["black"]}"
    blue: "{ansi["blue"]}"
    cyan: "{ansi["cyan"]}"
    green: "{ansi["green"]}"
    magenta: "{ansi["magenta"]}"
    red: "{ansi["red"]}"
    white: "{ansi["white"]}"
    yellow: "{ansi["yellow"]}"
"""


def _rgb(hex_color: str) -> str:
    """Convert #rrggbb hex color to Zellij's 'r g b' space-separated format."""
    c = hex_color.lstrip("#")
    return f"{int(c[0:2], 16)} {int(c[2:4], 16)} {int(c[4:6], 16)}"


def generate_zellij(palette: dict, variant: str) -> str:
    """Generate KDL configuration content for Zellij multiplexer.

    Uses the current Zellij theme spec (UI components with base/background
    and emphasis_0..3 attributes), not the legacy fg/bg ANSI syntax.
    """
    base = palette[variant]["base"]
    accents = palette[variant]["accents"]
    ui = palette[variant]["ui"]

    theme_name = f"guttenbergovitz{variant_suffix(variant)}"

    fg = base["fg"]
    bg = base["bg"]
    bg_dark = base["bg_dark"]
    bg_light = base["bg_light"]
    selection = ui["selection"]
    border = ui["border"]
    red = accents["red"]
    green = accents["green"]
    yellow = accents["yellow"]
    orange = accents["orange"]
    blue = accents["blue"]
    purple = accents["purple"]
    cyan = accents["cyan"]

    em0, em1, em2, em3 = orange, blue, green, purple

    def block(name: str, c_base: str, c_bg: str) -> str:
        return f"""        {name} {{
            base {_rgb(c_base)}
            background {_rgb(c_bg)}
            emphasis_0 {_rgb(em0)}
            emphasis_1 {_rgb(em1)}
            emphasis_2 {_rgb(em2)}
            emphasis_3 {_rgb(em3)}
        }}
"""

    components = ""
    components += block("text_unselected", fg, bg)
    components += block("text_selected", fg, selection)
    components += block("ribbon_unselected", fg, bg_light)
    components += block("ribbon_selected", bg_dark, fg)
    components += block("table_title", yellow, bg)
    components += block("table_cell_unselected", fg, bg)
    components += block("table_cell_selected", fg, selection)
    components += block("list_unselected", fg, bg)
    components += block("list_selected", fg, selection)
    components += block("frame_unselected", border, bg)
    components += block("frame_selected", orange, bg)
    components += block("frame_highlight", yellow, bg)
    components += block("exit_code_success", green, bg)
    components += block("exit_code_error", red, bg)

    players = [orange, cyan, green, yellow, purple, blue, red, fg, bg_light, bg_dark]
    player_lines = "\n".join(
        f"            player_{i} {_rgb(c)}" for i, c in enumerate(players, start=1)
    )

    return f"""themes {{
    {theme_name} {{
{components}
        multiplayer_user_colors {{
{player_lines}
        }}
    }}
}}
"""


def generate_herdr(palette: dict, variant: str) -> str:
    """Generate TOML fragment for Herdr's [theme.custom] section.

    Herdr has no external theme files; colors are configured inline in
    ~/.config/herdr/config.toml via [theme.custom].
    """
    base = palette[variant]["base"]
    accents = palette[variant]["accents"]
    ui = palette[variant]["ui"]
    status = palette[variant]["status"]

    theme_name = f"guttenbergovitz{variant_suffix(variant)}"

    tokens = {
        "accent": accents["orange"],
        "panel_bg": base["bg"],
        "surface0": base["bg_light"],
        "surface1": ui["selection"],
        "surface_dim": base["bg_dark"],
        "overlay0": base["fg_dim"],
        "overlay1": base["fg_dark"],
        "text": base["fg"],
        "subtext0": base["fg_dim"],
        "mauve": accents["purple"],
        "green": accents["green"],
        "yellow": accents["yellow"],
        "red": status["error"],
        "blue": accents["blue"],
        "teal": accents["cyan"],
        "peach": accents["orange"],
    }

    custom_lines = "\n".join(f'{key} = "{color}"' for key, color in tokens.items())

    return f"""# {theme_name} theme for Herdr
# Herdr has no external theme files - paste this into ~/.config/herdr/config.toml
# (or install with: make install). Existing [theme.custom] entries are replaced.
[theme]
name = "terminal"

[theme.custom]
{custom_lines}
"""


def generate_iterm(palette: dict, variant: str) -> str:
    """Generate PLIST content for iTerm colors."""
    base = palette[variant]["base"]
    ansi = palette[variant]["terminal"]["ansi"]
    ansi_bright = palette[variant]["terminal"]["ansi_bright"]
    ui = palette[variant]["ui"]

    out = [ITERM_HEADER]

    out.append(iterm_color_block("Background Color", base["bg"]))
    out.append(iterm_color_block("Foreground Color", base["fg"]))
    out.append(iterm_color_block("Cursor Color", ui["cursor"]))
    out.append(iterm_color_block("Selection Color", ui["selection"]))
    out.append(iterm_color_block("Selected Text Color", base["bg"]))

    order = [
        ("Ansi 0 Color", ansi["black"]),
        ("Ansi 1 Color", ansi["red"]),
        ("Ansi 2 Color", ansi["green"]),
        ("Ansi 3 Color", ansi["yellow"]),
        ("Ansi 4 Color", ansi["blue"]),
        ("Ansi 5 Color", ansi["magenta"]),
        ("Ansi 6 Color", ansi["cyan"]),
        ("Ansi 7 Color", ansi["white"]),
        ("Ansi 8 Color", ansi_bright["black"]),
        ("Ansi 9 Color", ansi_bright["red"]),
        ("Ansi 10 Color", ansi_bright["green"]),
        ("Ansi 11 Color", ansi_bright["yellow"]),
        ("Ansi 12 Color", ansi_bright["blue"]),
        ("Ansi 13 Color", ansi_bright["magenta"]),
        ("Ansi 14 Color", ansi_bright["cyan"]),
        ("Ansi 15 Color", ansi_bright["white"]),
    ]

    for key, val in order:
        out.append(iterm_color_block(key, val))

    out.append(ITERM_FOOTER)
    return "".join(out)


def generate_firefox(palette: dict, variant: str) -> str:
    """Generate Firefox static WebExtension theme manifest.json."""
    base = palette[variant]["base"]
    accents = palette[variant]["accents"]
    ui = palette[variant]["ui"]
    meta = palette["meta"]

    light = is_light(variant)
    name = variant_name(variant)
    gecko_id = f"guttenbergovitz-{variant}@guttenbergovitz.dev"
    toolbar_field_bg = base["bg_light"] if light else base["bg_dark"]

    manifest = {
        "manifest_version": 2,
        "name": name,
        "version": meta["version"],
        "description": meta["description"],
        "author": meta["author"],
        "browser_specific_settings": {
            "gecko": {
                "id": gecko_id,
            }
        },
        "theme": {
            "properties": {
                "color_scheme": "light" if light else "dark",
            },
            "colors": {
                "frame": base["bg_dark"],
                "frame_inactive": base["bg_dark"],
                "tab_background_text": base["fg_dark"],
                "tab_text": base["fg_light"],
                "tab_selected": base["bg"],
                "tab_line": accents["orange"],
                "tab_loading": accents["orange"],
                "toolbar": base["bg"],
                "toolbar_text": base["fg"],
                "toolbar_field": toolbar_field_bg,
                "toolbar_field_text": base["fg"],
                "toolbar_field_border": ui["border"],
                "toolbar_field_focus": base["bg_light"],
                "toolbar_field_text_focus": base["fg_light"],
                "toolbar_field_border_focus": accents["orange"],
                "toolbar_field_highlight": ui["selection"],
                "toolbar_field_highlight_text": base["fg_light"],
                "toolbar_top_separator": ui["border"],
                "toolbar_bottom_separator": ui["border"],
                "toolbar_vertical_separator": ui["border"],
                "bookmark_text": base["fg"],
                "icons": base["fg_dark"],
                "icons_attention": accents["orange"],
                "button_background_hover": ui["selection"],
                "button_background_active": ui["border"],
                "popup": base["bg_light"],
                "popup_text": base["fg"],
                "popup_border": ui["border"],
                "popup_highlight": ui["selection"],
                "popup_highlight_text": base["fg_light"],
                "sidebar": base["bg_dark"],
                "sidebar_text": base["fg"],
                "sidebar_border": ui["border"],
                "sidebar_highlight": ui["selection"],
                "sidebar_highlight_text": base["fg_light"],
                "ntp_background": base["bg"],
                "ntp_text": base["fg"],
                "ntp_card_background": base["bg_light"],
            },
        },
    }
    return json.dumps(manifest, indent=2) + "\n"


def generate_opencode(palette: dict, palette_variants=("dark", "light")) -> str:
    """Generate OpenCode theme JSON with both theme slots filled.

    For the standard file the slots hold dark and light colors. The Royal file
    passes ("royal", "royal") so either theme mode shows the Royal palette.
    """
    dark_variant, light_variant = palette_variants

    def c(variant: str, section: str, key: str) -> str:
        return palette[variant][section][key]

    def pair(section: str, key: str) -> dict:
        return {
            "dark": c(dark_variant, section, key),
            "light": c(light_variant, section, key),
        }

    theme = {
        "$schema": "https://opencode.ai/theme.json",
        "defs": {},
        "theme": {
            "primary": pair("accents", "blue"),
            "secondary": pair("accents", "purple"),
            "accent": pair("accents", "cyan"),
            "error": pair("status", "error"),
            "warning": pair("status", "warning"),
            "success": pair("status", "success"),
            "info": pair("status", "info"),
            "text": pair("base", "fg"),
            "textMuted": pair("base", "fg_dim"),
            "background": pair("base", "bg"),
            "backgroundPanel": pair("base", "bg_light"),
            "backgroundElement": pair("base", "bg_dark"),
            "border": pair("ui", "border"),
            "borderActive": {
                "dark": c(dark_variant, "accents", "cyan"),
                "light": c(light_variant, "accents", "cyan"),
            },
            "borderSubtle": pair("ui", "border"),
            "diffAdded": {
                "dark": c(dark_variant, "git", "added"),
                "light": c(light_variant, "git", "added"),
            },
            "diffRemoved": {
                "dark": c(dark_variant, "git", "deleted"),
                "light": c(light_variant, "git", "deleted"),
            },
            "diffContext": pair("base", "fg_dim"),
            "diffHunkHeader": pair("ui", "border"),
            "diffHighlightAdded": {
                "dark": c(dark_variant, "git", "added"),
                "light": c(light_variant, "git", "added"),
            },
            "diffHighlightRemoved": {
                "dark": c(dark_variant, "git", "deleted"),
                "light": c(light_variant, "git", "deleted"),
            },
            "diffAddedBg": pair("diff", "add"),
            "diffRemovedBg": pair("diff", "delete"),
            "diffContextBg": pair("base", "bg"),
            "diffLineNumber": pair("ui", "line_number"),
            "diffAddedLineNumberBg": pair("diff", "add"),
            "diffRemovedLineNumberBg": pair("diff", "delete"),
            "markdownText": pair("base", "fg"),
            "markdownHeading": pair("accents", "yellow"),
            "markdownLink": pair("accents", "blue"),
            "markdownLinkText": pair("accents", "cyan"),
            "markdownCode": pair("accents", "green"),
            "markdownBlockQuote": pair("base", "fg_dim"),
            "markdownEmph": pair("accents", "orange"),
            "markdownStrong": pair("accents", "yellow"),
            "markdownHorizontalRule": pair("ui", "border"),
            "markdownListItem": pair("accents", "yellow"),
            "markdownListEnumeration": pair("accents", "orange"),
            "markdownImage": pair("accents", "blue"),
            "markdownImageText": pair("accents", "cyan"),
            "markdownCodeBlock": pair("base", "fg"),
            "syntaxComment": pair("semantic", "comment"),
            "syntaxKeyword": pair("semantic", "keyword"),
            "syntaxFunction": pair("semantic", "function"),
            "syntaxVariable": pair("semantic", "variable"),
            "syntaxString": pair("semantic", "string"),
            "syntaxNumber": pair("semantic", "number"),
            "syntaxType": pair("semantic", "type"),
            "syntaxOperator": pair("semantic", "operator"),
            "syntaxPunctuation": pair("semantic", "punctuation"),
        },
    }
    return json.dumps(theme, indent=4) + "\n"


def generate_codex(
    palette: Mapping[str, Mapping[str, Mapping[str, str]]], variant: str
) -> bytes:
    """Generate a Codex CLI TextMate theme plist for one palette variant."""
    colors = palette[variant]
    scopes = (
        ("semantic", "comment", ("comment", "comment.block", "comment.line"), True),
        (
            "semantic",
            "keyword",
            ("keyword", "keyword.control", "storage", "storage.type"),
            False,
        ),
        ("semantic", "operator", ("keyword.operator",), False),
        ("semantic", "string", ("string", "string.quoted", "string.template"), False),
        (
            "semantic",
            "number",
            ("constant.numeric", "constant.language.null"),
            False,
        ),
        (
            "semantic",
            "type",
            ("entity.name.type", "entity.name.class", "support.type"),
            False,
        ),
        (
            "semantic",
            "function",
            ("entity.name.function", "support.function"),
            False,
        ),
        ("semantic", "variable", ("variable", "variable.other"), False),
        ("semantic", "parameter", ("variable.parameter",), False),
        ("semantic", "property", ("variable.other.property",), False),
        ("semantic", "boolean", ("constant.language.boolean",), False),
        (
            "semantic",
            "attribute",
            ("entity.other.attribute-name", "entity.name.decorator"),
            False,
        ),
        ("semantic", "tag", ("entity.name.tag",), False),
        ("semantic", "punctuation", ("punctuation",), False),
        (
            "semantic",
            "special",
            ("constant.language", "variable.language", "support.constant"),
            False,
        ),
        (
            "accents",
            "cyan",
            (
                "entity.name.macro",
                "entity.name.function.macro",
                "support.function.macro",
            ),
            False,
        ),
        ("accents", "cyan", ("string.regexp", "string.regex"), False),
    )
    settings: list[TextMateDefaults | TextMateScopeRule] = [
        {
            "settings": {
                "background": colors["base"]["bg"],
                "foreground": colors["base"]["fg"],
            }
        }
    ]
    for section, token, token_scopes, italic in scopes:
        rule: TextMateScopeRule = {
            "scope": token_scopes,
            "settings": {"foreground": colors[section][token]},
        }
        if italic:
            rule["settings"]["fontStyle"] = "italic"
        settings.append(rule)

    theme = {
        "name": variant_name(variant),
        "semanticClass": "theme.guttenbergovitz",
        "uuid": str(uuid5(NAMESPACE_URL, f"guttenbergovitz/codex/{variant}")),
        "colorSpace": "srgb",
        "settings": settings,
        "version": 2,
    }
    return plistlib.dumps(theme, fmt=plistlib.FMT_XML, sort_keys=False)


def get_nested_val(data, path_str):
    """Retrieve nested dictionary value using a dot-separated path string."""
    parts = path_str.split(".")
    cur = data
    for part in parts:
        cur = cur[part]
    return cur


def render_template_obj(obj, palette, variant):
    """Recursively render template placeholders in dict or list structures."""
    if isinstance(obj, str):
        if obj.startswith("{{") and obj.endswith("}}"):
            path = obj[2:-2]
            return get_nested_val(palette[variant], path)
        elif "{{" in obj:
            m = re.match(r"\{\{([^}]+)\}\}(.*)", obj)
            if m:
                path = m.group(1)
                suffix = m.group(2)
                val = get_nested_val(palette[variant], path)
                return f"{val}{suffix}"
        return obj
    elif isinstance(obj, dict):
        return {k: render_template_obj(v, palette, variant) for k, v in obj.items()}
    elif isinstance(obj, list):
        return [render_template_obj(x, palette, variant) for x in obj]
    return obj


def main():
    if not PALETTE_FILE.exists():
        print(f"Error: reference palette not found at {PALETTE_FILE}")
        return

    palette = json.loads(PALETTE_FILE.read_text())

    # 1. Generate Terminal Themes
    for variant in VARIANTS:
        print(f"Generating terminal configs for '{variant}' variant...")

        # Kitty
        kitty_suffix = variant_suffix(variant)
        kitty_content = generate_kitty(palette, variant)
        kitty_path = ROOT / "kitty" / f"guttenbergovitz{kitty_suffix}.conf"
        kitty_path.write_text(kitty_content)
        print(f"  ✔ Kitty: {kitty_path.name}")

        # Ghostty
        ghostty_suffix = variant_suffix(variant)
        ghostty_content = generate_ghostty(palette, variant)
        ghostty_path = ROOT / "ghostty" / f"guttenbergovitz{ghostty_suffix}"
        ghostty_path.write_text(ghostty_content)
        print(f"  ✔ Ghostty: {ghostty_path.name}")

        # Warp
        warp_suffix = variant_suffix(variant)
        warp_content = generate_warp(palette, variant)
        warp_path = ROOT / "warp" / f"guttenbergovitz{warp_suffix}.yaml"
        warp_path.write_text(warp_content)
        print(f"  ✔ Warp: {warp_path.name}")

        # Zellij
        zellij_suffix = variant_suffix(variant)
        zellij_content = generate_zellij(palette, variant)
        zellij_path = ROOT / "zellij" / f"guttenbergovitz{zellij_suffix}.kdl"
        zellij_path.write_text(zellij_content)
        print(f"  ✔ Zellij: {zellij_path.name}")

        # Herdr
        herdr_suffix = variant_suffix(variant)
        herdr_content = generate_herdr(palette, variant)
        herdr_path = ROOT / "herdr" / f"guttenbergovitz{herdr_suffix}.toml"
        herdr_path.parent.mkdir(exist_ok=True)
        herdr_path.write_text(herdr_content)
        print(f"  ✔ Herdr: {herdr_path.name}")

        # iTerm
        iterm_name = variant_name(variant).replace(" ", "-")
        iterm_content = generate_iterm(palette, variant)
        iterm_path = ROOT / "iterm" / f"{iterm_name}.itermcolors"
        iterm_path.write_text(iterm_content)
        print(f"  ✔ iTerm: {iterm_path.name}")

    # 2. Render Editor Themes from Templates
    print("\nRendering editor themes from templates...")

    # VS Code (dark, light, royal, monochrome variants)
    for variant in VARIANTS:
        suffix = variant_suffix(variant)
        tmpl_variant = template_variant(variant)
        tmpl_file = TEMPLATES_DIR / f"vscode-{tmpl_variant}.json.tmpl"
        if tmpl_file.exists():
            tmpl_data = json.loads(tmpl_file.read_text())
            rendered = render_template_obj(tmpl_data, palette, variant)
            rendered["name"] = variant_name(variant)
            dest_file = (
                ROOT / "vscode" / "themes" / f"guttenbergovitz{suffix}-color-theme.json"
            )
            dest_file.write_text(json.dumps(rendered, indent=4))
            print(f"  ✔ VS Code ({variant}): {dest_file.name}")

    # 3. Generate OpenCode Themes
    print("\nGenerating OpenCode themes...")
    opencode_dir = ROOT / "opencode"
    opencode_dir.mkdir(exist_ok=True)
    opencode_path = opencode_dir / "guttenbergovitz.json"
    opencode_path.write_text(generate_opencode(palette))
    print(f"  ✔ OpenCode: {opencode_path.name}")
    opencode_royal_path = opencode_dir / "guttenbergovitz-royal.json"
    opencode_royal_path.write_text(generate_opencode(palette, ("royal", "royal")))
    print(f"  ✔ OpenCode Royal: {opencode_royal_path.name}")
    opencode_como_path = opencode_dir / "guttenbergovitz-como.json"
    opencode_como_path.write_text(generate_opencode(palette, ("como", "como")))
    print(f"  ✔ OpenCode Como: {opencode_como_path.name}")
    opencode_como_mono_path = opencode_dir / "guttenbergovitz-como-monochrome.json"
    opencode_como_mono_path.write_text(
        generate_opencode(palette, ("como-monochrome", "como-monochrome"))
    )
    print(f"  ✔ OpenCode Como Monochrome: {opencode_como_mono_path.name}")
    opencode_mono_path = opencode_dir / "guttenbergovitz-monochrome.json"
    opencode_mono_path.write_text(
        generate_opencode(palette, ("monochrome", "light-monochrome"))
    )
    print(f"  ✔ OpenCode Monochrome: {opencode_mono_path.name}")
    opencode_royal_mono_path = opencode_dir / "guttenbergovitz-royal-monochrome.json"
    opencode_royal_mono_path.write_text(
        generate_opencode(palette, ("royal-monochrome", "royal-monochrome"))
    )
    print(f"  ✔ OpenCode Royal Monochrome: {opencode_royal_mono_path.name}")

    # 4. Generate Codex CLI TextMate Themes
    print("\nGenerating Codex CLI themes...")
    codex_dir = ROOT / "codex"
    codex_dir.mkdir(exist_ok=True)
    for variant in VARIANTS:
        suffix = variant_suffix(variant)
        codex_path = codex_dir / f"guttenbergovitz{suffix}.tmTheme"
        codex_path.write_bytes(generate_codex(palette, variant))
        print(f"  ✔ Codex CLI ({variant}): {codex_path.name}")

    # 5. Generate Firefox Themes
    print("\nGenerating Firefox themes...")
    for variant in VARIANTS:
        firefox_dir = ROOT / "firefox" / variant
        firefox_dir.mkdir(parents=True, exist_ok=True)
        firefox_path = firefox_dir / "manifest.json"
        firefox_path.write_text(generate_firefox(palette, variant))
        print(f"  ✔ Firefox ({variant}): {firefox_path.relative_to(ROOT)}")

    # Zed
    zed_tmpl_file = TEMPLATES_DIR / "zed.json.tmpl"
    if zed_tmpl_file.exists():
        zed_tmpl = json.loads(zed_tmpl_file.read_text())
        zed_source = next(
            theme
            for theme in zed_tmpl.get("themes", [])
            if theme.get("appearance") == "dark"
        )
        zed_light_source = next(
            theme
            for theme in zed_tmpl.get("themes", [])
            if theme.get("appearance") == "light"
        )
        zed_style_template = copy.deepcopy(zed_source["style"])
        zed_light_style_template = copy.deepcopy(zed_light_source["style"])

        for theme in zed_tmpl.get("themes", []):
            theme_variant = theme.get("appearance", "dark")
            theme["style"] = render_template_obj(theme["style"], palette, theme_variant)

        royal_theme = copy.deepcopy(zed_source)
        royal_theme["name"] = variant_name("royal")
        royal_theme["appearance"] = "dark"
        royal_theme["style"] = render_template_obj(zed_style_template, palette, "royal")
        zed_tmpl.setdefault("themes", []).append(royal_theme)

        como_theme = copy.deepcopy(zed_source)
        como_theme["name"] = variant_name("como")
        como_theme["appearance"] = "dark"
        como_theme["style"] = render_template_obj(zed_style_template, palette, "como")
        zed_tmpl.setdefault("themes", []).append(como_theme)

        for mono_variant in ("monochrome", "light-monochrome", "royal-monochrome", "como-monochrome"):
            source = zed_light_source if is_light(mono_variant) else zed_source
            style_template = (
                zed_light_style_template
                if is_light(mono_variant)
                else zed_style_template
            )
            mono_theme = copy.deepcopy(source)
            mono_theme["name"] = variant_name(mono_variant)
            mono_theme["appearance"] = "light" if is_light(mono_variant) else "dark"
            mono_theme["style"] = render_template_obj(
                style_template, palette, mono_variant
            )
            zed_tmpl.setdefault("themes", []).append(mono_theme)

        dest_file = ROOT / "zed" / "guttenbergovitz.json"
        dest_file.write_text(json.dumps(zed_tmpl, indent=4))
        print(f"  ✔ Zed (combined): {dest_file.name}")


if __name__ == "__main__":
    main()
