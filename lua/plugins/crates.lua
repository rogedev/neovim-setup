-- import crates plugin safely
local status, crates = pcall(require, "crates")
if not status then
	return
end

crates.setup({
	-- in-process LSP: completion, hover and code actions for Cargo.toml
	lsp = {
		enabled = true,
		actions = true,
		completion = true,
		hover = true,
	},
})
