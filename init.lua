vim.g.python3_host_prog = "/Library/Frameworks/Python.framework/Versions/3.11/bin/python3"
vim.g.ruby_host_prog = "/Users/carlosrogeliorivasmireles/.rbenv/versions/3.3.6/bin/neovim-ruby-host"
vim.g.loaded_perl_provider = 0
if vim.fn.has("ttyin") == 0 and vim.fn.has("ttyout") == 0 then
	vim.g.loaded_wakatime = 1
end

require("plugins-setup")
require("core.options")
require("core.keymaps")
require("core.colorscheme")
require("plugins.comment")
require("plugins.nvim-tree")
require("plugins.lualine")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.nvim-cmp")
require("plugins.lsp.mason")
require("plugins.lsp.lspconfig")
require("plugins.lsp.null-ls")
require("plugins.lsp.lspsaga")
require("plugins.crates")
