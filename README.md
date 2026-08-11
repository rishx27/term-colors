# term-colors

Terminal color definitions for bash prompts plus a swatch renderer that previews
each palette entry and tints nginx access log lines by response status.

## Quick start

Clone and source the palette from your shell:

    git clone https://github.com/rishx27/term-colors.git
    cd term-colors
    . palette/colors.sh
    ./bin/swatch.sh

## Flags

`bin/swatch.sh` accepts the following options.

| Flag | Argument | Default | Purpose |
| --- | --- | --- | --- |
| `--names-only` | none | off | Print color names without escape codes |
| `--sample-log` | none | off | Render nginx access log lines by status |
| `--theme` | name | `default` | Palette key from `palette/palette.json` |
| `--help` | none | off | Show usage and exit 0 |

Exit codes:

| Code | Meaning |
| --- | --- |
| 0 | Swatches rendered |
| 2 | Unknown flag or missing argument |
| 3 | Theme not found in the palette file |

## Sample output

    $ ./bin/swatch.sh --names-only
    black red green yellow blue magenta cyan white
    bright_black bright_red bright_green bright_yellow
    bright_blue bright_magenta bright_cyan bright_white

    $ ./bin/swatch.sh --sample-log
    200 GET /index.html
    301 GET /old-page
    404 GET /missing.png
    500 POST /api/checkout
    502 GET /api/status

Status mapping: 2xx green, 3xx cyan, 4xx yellow, 5xx red, anything else dim.

## Shell integration

Add the snippet to your rc file:

    . "$HOME/src/term-colors/bashrc/colors.bashrc"

It guards against double sourcing and exports `C_*` variables for prompts.

## Tests

    ./tests/check_palette.sh

The check sources the palette, confirms every named color resolves, verifies
the nginx status mapping, and parses `palette/palette.json` with the Python
standard library.

## Layout

    palette/colors.sh       color definitions and helpers
    palette/palette.json    theme table with hex and ANSI codes
    bin/swatch.sh           swatch and log line renderer
    bashrc/colors.bashrc    prompt snippet
    tests/check_palette.sh  validation script
