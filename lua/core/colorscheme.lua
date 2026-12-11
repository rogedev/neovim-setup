-- One Dark, matched to Ghostty's "Atom One Dark" theme
local onedark_status, onedark = pcall(require, "onedark")
if onedark_status then
	onedark.setup({
		style = "dark", -- background #282c34, same as Ghostty's config
	})
end

local status, _ = pcall(vim.cmd, "colorscheme onedark")

if not status then
	print("colorscheme not found")
	return
end
