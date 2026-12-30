# Guttenbergovitz for tmux

## Install

Add to your `~/.tmux.conf`:

```bash
# Dark theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz.tmux.conf

# Or light theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-light.tmux.conf

# Or royal theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-royal.tmux.conf

# Or como theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-como.tmux.conf

# Or como monochrome theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-como-monochrome.tmux.conf

# Or a monochrome theme
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-monochrome.tmux.conf
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-light-monochrome.tmux.conf
source-file /path/to/guttenbergovitz-theme/tmux/guttenbergovitz-royal-monochrome.tmux.conf
```

Then reload: `tmux source-file ~/.tmux.conf`

## With TPM

If using [TPM](https://github.com/tmux-plugins/tpm), copy the theme file to `~/.tmux/themes/` and source it.
