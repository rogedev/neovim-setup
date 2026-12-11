-- import nvim-treesitter plugin safely
local status, treesitter = pcall(require, "nvim-treesitter.configs")
if not status then
	return
end

treesitter.setup({
	-- syntax highlighting from real parse trees (much richer than regex syntax)
	highlight = { enable = true },
	indent = { enable = true },
	-- auto close/rename html & jsx tags (nvim-ts-autotag)
	autotag = { enable = true },
	ensure_installed = {
		"lua",
		"vim",
		"vimdoc",
		"query",
		"javascript",
		"typescript",
		"tsx",
		"json",
		"html",
		"css",
		"python",
		"go",
		"gomod",
		"gosum",
		"rust",
		"toml",
		"yaml",
		"markdown",
		"markdown_inline",
		"bash",
		"dockerfile",
		"gitignore",
	},
	auto_install = true,
})
