local options = require("limonluk.config").options

-- Limonluk palette. Neutrals follow Rosé Pine; the six hues and their bright
-- variants are the Limonluk ANSI colours, named for what they are.
local variants = {
	gece = {
		_nc = "#16141f",
		base = "#191724",
		surface = "#1f1d2e",
		overlay = "#26233a",
		muted = "#7a7693",
		subtle = "#908caa",
		text = "#e0def4",
		highlight_low = "#21202e",
		highlight_med = "#403d52",
		highlight_high = "#524f67",
		black = "#353248",
		bright_black = "#7a7693",
		red = "#e8777d",
		bright_red = "#fda0a3",
		green = "#7dbd7f",
		bright_green = "#a5e0a5",
		yellow = "#ebc669",
		bright_yellow = "#fdde93",
		blue = "#6ea1e2",
		bright_blue = "#9ac4fb",
		magenta = "#ca8ace",
		bright_magenta = "#e5aee8",
		cyan = "#6ac9ce",
		bright_cyan = "#96e8ec",
		white = "#bdbad3",
		bright_white = "#f1f0fe",
		none = "NONE",
	},
	sabah = {
		_nc = "#f8f0e7",
		base = "#faf4ed",
		surface = "#fffaf3",
		overlay = "#f2e9e1",
		muted = "#86839a",
		subtle = "#686385",
		text = "#4d476e",
		highlight_low = "#f4ede8",
		highlight_med = "#e8dbd1",
		highlight_high = "#cecacd",
		black = "#35314d",
		bright_black = "#86839a",
		red = "#aa565a",
		bright_red = "#9a0b2c",
		green = "#467a48",
		bright_green = "#005f0e",
		yellow = "#8a6b03",
		bright_yellow = "#6f5000",
		blue = "#4770a5",
		bright_blue = "#0049a1",
		magenta = "#915c94",
		bright_magenta = "#7b1f81",
		cyan = "#237a7f",
		bright_cyan = "#005b60",
		white = "#e1d9d3",
		bright_white = "#fdf9f4",
		none = "NONE",
	},
}

if options.palette ~= nil and next(options.palette) then
	-- handle variant specific overrides
	for variant_name, override_palette in pairs(options.palette) do
		if variants[variant_name] then
			variants[variant_name] = vim.tbl_extend("force", variants[variant_name], override_palette or {})
		end
	end
end

if variants[options.variant] ~= nil then
	return variants[options.variant]
end

return vim.o.background == "light" and variants.sabah or variants[options.dark_variant or "gece"]
