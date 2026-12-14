local p = require("limonluk.palette")
local config = require("limonluk.config")

local bg_base = p.surface
if config.options.styles.transparency then
	bg_base = "NONE"
end

return {
	normal = {
		a = { bg = p.blue, fg = p.base, gui = "bold" },
		b = { bg = p.overlay, fg = p.blue },
		c = { bg = bg_base, fg = p.text },
	},
	insert = {
		a = { bg = p.green, fg = p.base, gui = "bold" },
		b = { bg = p.overlay, fg = p.green },
		c = { bg = bg_base, fg = p.text },
	},
	visual = {
		a = { bg = p.magenta, fg = p.base, gui = "bold" },
		b = { bg = p.overlay, fg = p.magenta },
		c = { bg = bg_base, fg = p.text },
	},
	replace = {
		a = { bg = p.red, fg = p.base, gui = "bold" },
		b = { bg = p.overlay, fg = p.red },
		c = { bg = bg_base, fg = p.text },
	},
	command = {
		a = { bg = p.yellow, fg = p.base, gui = "bold" },
		b = { bg = p.overlay, fg = p.yellow },
		c = { bg = bg_base, fg = p.text },
	},
	inactive = {
		a = { bg = bg_base, fg = p.muted, gui = "bold" },
		b = { bg = bg_base, fg = p.muted },
		c = { bg = bg_base, fg = p.muted },
	},
}
