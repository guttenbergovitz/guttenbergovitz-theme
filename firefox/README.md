# Guttenbergovitz for Firefox

Warm, low-contrast static WebExtension themes for Firefox in **Dark**, **Light**, **Royal**, **Como**, and four **Monochrome** variants, generated from [`palette.json`](../palette.json).

## Variants

- `firefox/dark/manifest.json` — **Guttenbergovitz** (`guttenbergovitz-dark@guttenbergovitz.dev`)
- `firefox/light/manifest.json` — **Guttenbergovitz Light** (`guttenbergovitz-light@guttenbergovitz.dev`)
- `firefox/royal/manifest.json` — **Guttenbergovitz Royal** (`guttenbergovitz-royal@guttenbergovitz.dev`)
- `firefox/como/manifest.json` — **Guttenbergovitz Como** (`guttenbergovitz-como@guttenbergovitz.dev`)
- `firefox/como-monochrome/manifest.json` — **Guttenbergovitz Como Monochrome** (`guttenbergovitz-como-monochrome@guttenbergovitz.dev`)
- `firefox/monochrome/manifest.json` — **Guttenbergovitz Monochrome** (`guttenbergovitz-monochrome@guttenbergovitz.dev`)
- `firefox/light-monochrome/manifest.json` — **Guttenbergovitz Light Monochrome** (`guttenbergovitz-light-monochrome@guttenbergovitz.dev`)
- `firefox/royal-monochrome/manifest.json` — **Guttenbergovitz Royal Monochrome** (`guttenbergovitz-royal-monochrome@guttenbergovitz.dev`)

## Try Locally (Temporary)

1. Open `about:debugging#/runtime/this-firefox` in Firefox.
2. Click **Load Temporary Add-on...**.
3. Select `firefox/dark/manifest.json`, `firefox/light/manifest.json`, `firefox/royal/manifest.json`, `firefox/como/manifest.json`, `firefox/como-monochrome/manifest.json`, or one of the `monochrome` manifests.

## Package for AMO (addons.mozilla.org)

Build all `.xpi` packages from the repository root:

```bash
make package.firefox
```

This creates:
- `firefox/guttenbergovitz-dark.xpi`
- `firefox/guttenbergovitz-light.xpi`
- `firefox/guttenbergovitz-royal.xpi`
- `firefox/guttenbergovitz-como.xpi`
- `firefox/guttenbergovitz-como-monochrome.xpi`
- `firefox/guttenbergovitz-monochrome.xpi`
- `firefox/guttenbergovitz-light-monochrome.xpi`
- `firefox/guttenbergovitz-royal-monochrome.xpi`

Upload either `.xpi` (or `.zip`) to the [Mozilla Add-ons Developer Hub](https://addons.mozilla.org/developers/) as **Listed** (public store) or **Unlisted** (signed `.xpi` for self-distribution).
