local null_ls = require("null-ls")
local eslint_d_status, eslint_d = pcall(require, "none-ls.diagnostics.eslint_d")

local sources = {
	null_ls.builtins.formatting.prettier,
	null_ls.builtins.formatting.stylua,
	null_ls.builtins.formatting.gofumpt,
	null_ls.builtins.formatting.goimports_reviser,
	null_ls.builtins.formatting.golines,
}

if eslint_d_status then
	table.insert(sources, eslint_d)
end

null_ls.setup({
	sources = sources,
	on_attach = function()
		vim.cmd("autocmd BufWritePre <buffer> lua vim.lsp.buf.format()")
	end,
})
