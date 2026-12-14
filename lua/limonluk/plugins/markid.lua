--- Limonluk for markid
--- https://github.com/David-Kunz/markid
---
--- @usage
--- local highlights = require("limonluk.plugins.markid")
--- require("nvim-treesitter.configs").setup({ markid = { enable = true, colors = highlights } })

local p = require("limonluk.palette")

return { p.cyan, p.green, p.magenta }
