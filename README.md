<p align="center">
    <img src="https://limonluk.com/icon-gece.svg" width="80" alt="Limonluk logo: a lemon slice with six coloured segments" />
    <h2 align="center">Limonluk for Neovim</h2>
</p>

<p align="center">A soft, dusky colour scheme where every ANSI colour is the colour its name says.<br><b>Gece</b> for the night, <b>Sabah</b> for the morning.</p>

## Getting started

Install `limonluk-theme/neovim` with your package manager.

### [Built-in vim.pack](https://neovim.io/doc/user/pack/#_plugin-manager)

```lua
vim.pack.add({
	{
		src = "https://github.com/limonluk-theme/neovim",
		name = "limonluk",
	},
})
require("limonluk").setup()
vim.cmd("colorscheme limonluk")
```

### [lazy.nvim](https://lazy.folke.io/installation)

```lua
-- lua/plugins/limonluk.lua
return {
	"limonluk-theme/neovim",
	name = "limonluk",
	priority = 1000,
	config = function()
		vim.cmd("colorscheme limonluk")
	end,
}
```

## Options

> [!IMPORTANT]
> Configure options _before_ setting the colorscheme.

Limonluk has two variants: `gece` (dark) and `sabah` (light). By default it follows `vim.o.background`, using `sabah` when light and `dark_variant` when dark.

Colour values accept names from the Limonluk palette or any hex value, e.g. `"#fa8072"`. The palette names are the neutrals `base`, `surface`, `overlay`, `muted`, `subtle`, `text`, `highlight_low`, `highlight_med` and `highlight_high`, plus the 16 ANSI colours: `black`, `red`, `green`, `yellow`, `blue`, `magenta`, `cyan` and `white`, and each with a `bright_` prefix.

```lua
require("limonluk").setup({
    variant = "auto", -- auto, gece or sabah
    dark_variant = "gece",
    dim_inactive_windows = false,
    extend_background_behind_borders = true,

    enable = {
        terminal = true, -- set :terminal's 16 colours to the Limonluk ANSI palette
        legacy_highlights = true,
        migrations = true,
    },

    styles = {
        bold = true,
        italic = true,
        transparency = false,
    },

    groups = {
        border = "muted",
        link = "magenta",
        panel = "surface",

        error = "red",
        hint = "magenta",
        info = "cyan",
        ok = "green",
        note = "blue",
        todo = "yellow",
        warn = "yellow",

        git_add = "green",
        git_change = "yellow",
        git_delete = "red",
        git_dirty = "yellow",
        git_ignore = "muted",
        git_merge = "magenta",
        git_rename = "blue",
        git_stage = "magenta",
        git_text = "yellow",
        git_untracked = "subtle",

        h1 = "magenta",
        h2 = "cyan",
        h3 = "green",
        h4 = "yellow",
        h5 = "blue",
        h6 = "red",
    },

    palette = {
        -- Override the built-in palette per variant
        -- gece = { base = "#151320" },
    },

    -- Highlight groups are merged by default; set `inherit = false` to replace.
    highlight_groups = {
        -- Comment = { fg = "cyan" },
        -- Visual = { fg = "base", bg = "text", inherit = false },
    },

    before_highlight = function(group, highlight, palette) end,
})

vim.cmd("colorscheme limonluk")
-- vim.cmd("colorscheme limonluk-gece")
-- vim.cmd("colorscheme limonluk-sabah")
```

Lualine themes are included as `limonluk` and `limonluk-alt`.

## How colours are used

Limonluk keeps Rosé Pine's highlight structure, with each accent moved to its canonical hue: keywords blue, functions green, types and properties cyan, strings and constants yellow, parameters magenta, errors red. Git additions are green and changes yellow.

## Credits

This port is adapted from [rose-pine/neovim](https://github.com/rose-pine/neovim) by the [Rosé Pine](https://rosepinetheme.com) team. Limonluk keeps Rosé Pine's neutrals and soft character, and reassigns the accent colours to the canonical ANSI hues. All credit for the original design and structure goes to them. Please consider supporting [the Rosé Pine project](https://github.com/rose-pine).
