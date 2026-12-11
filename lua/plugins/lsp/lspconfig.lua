-- import cmp-nvim-lsp plugin safely
local cmp_nvim_lsp_status, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if not cmp_nvim_lsp_status then
	return
end

local keymap = vim.keymap -- for conciseness

-- enable keybinds only for when lsp server available
local on_attach = function(client, bufnr)
	-- keybind options
	local opts = { noremap = true, silent = true, buffer = bufnr }

	-- set keybinds
	keymap.set("n", "gf", "<cmd>Lspsaga lsp_finder<CR>", opts) -- show definition, references
	keymap.set("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts) -- got to declaration
	keymap.set("n", "gd", "<cmd>Lspsaga goto_definition<CR>", opts) -- go to definition
	keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", opts) -- go to implementation
	keymap.set("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", opts) -- see available code actions
	keymap.set("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", opts) -- smart rename
	keymap.set("n", "<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", opts) -- show  diagnostics for line
	keymap.set("n", "<leader>d", "<cmd>Lspsaga show_cursor_diagnostics<CR>", opts) -- show diagnostics for cursor
	keymap.set("n", "[d", "<cmd>Lspsaga diagnostic_jump_prev<CR>", opts) -- jump to previous diagnostic in buffer
	keymap.set("n", "]d", "<cmd>Lspsaga diagnostic_jump_next<CR>", opts) -- jump to next diagnostic in buffer
	keymap.set("n", "K", "<cmd>Lspsaga hover_doc<CR>", opts) -- show documentation for what is under cursor
	keymap.set("n", "<leader>o", "<cmd>LSoutlineToggle<CR>", opts) -- see outline on right hand side

end

-- used to enable autocompletion (assign to every lsp server config)
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Change the Diagnostic symbols in the sign column (gutter)
-- (not in youtube nvim video)
local signs = { Error = " ", Warn = " ", Hint = "ﴞ ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

vim.lsp.config("ts_ls", {
	capabilities = capabilities,
	on_attach = on_attach,
})

-- configure lua server (with special settings)
vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	on_attach = on_attach,
	settings = { -- custom settings for lua
		Lua = {
			-- make the language server recognize "vim" global
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				-- make language server aware of runtime files
				library = {
					[vim.fn.expand("$VIMRUNTIME/lua")] = true,
					[vim.fn.stdpath("config") .. "/lua"] = true,
				},
			},
		},
	},
})

vim.lsp.config("pyright", {
	on_attach = on_attach,
	capabilities = capabilities,
	filetypes = { "python" },
})

vim.lsp.config("gopls", {
	on_attach = on_attach,
	capabilities = capabilities,
	filetypes = { "go", "gomod", "gowork", "gotmpl" },
	settings = {
		gopls = {
			completeUnimported = true,
			usePlaceholders = true,
			analyses = {
				unusedparams = true,
			},
		},
	},
})

vim.lsp.enable({ "ts_ls", "lua_ls", "pyright", "gopls" })

-- rust: rustaceanvim starts rust-analyzer itself, so rust_analyzer is not enabled above.
-- It reads this table lazily when a rust buffer opens.
vim.g.rustaceanvim = {
	server = {
		capabilities = capabilities,
		on_attach = function(client, bufnr)
			on_attach(client, bufnr)

			local opts = { noremap = true, silent = true, buffer = bufnr }
			keymap.set("n", "<leader>ca", function()
				vim.cmd.RustLsp("codeAction") -- code actions incl. grouped rust-analyzer actions
			end, opts)
			keymap.set("n", "K", function()
				vim.cmd.RustLsp({ "hover", "actions" }) -- hover with run/debug/references actions
			end, opts)
			keymap.set("n", "<leader>rr", function()
				vim.cmd.RustLsp("runnables") -- pick a binary/test/example to run
			end, opts)
			keymap.set("n", "<leader>rt", function()
				vim.cmd.RustLsp("testables") -- pick a test to run
			end, opts)
			keymap.set("n", "<leader>re", function()
				vim.cmd.RustLsp("explainError") -- explain the error under cursor
			end, opts)
			keymap.set("n", "<leader>rm", function()
				vim.cmd.RustLsp("expandMacro") -- expand macro under cursor
			end, opts)
			keymap.set("n", "<leader>rc", function()
				vim.cmd.RustLsp("openCargo") -- open Cargo.toml
			end, opts)

			-- format with rustfmt on save
			vim.api.nvim_create_autocmd("BufWritePre", {
				buffer = bufnr,
				callback = function()
					vim.lsp.buf.format({ bufnr = bufnr, id = client.id })
				end,
			})
		end,
		default_settings = {
			["rust-analyzer"] = {
				cargo = { allFeatures = true },
				check = { command = "clippy" }, -- clippy lints on save
				procMacro = { enable = true },
				inlayHints = { closureReturnTypeHints = { enable = "with_block" } },
			},
		},
	},
}

-- show rust-analyzer's inlay hints (types, parameter names)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client and client.name == "rust-analyzer" then
			vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		end
	end,
})
