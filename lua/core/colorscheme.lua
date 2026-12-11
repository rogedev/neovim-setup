-- import gruvbox plugin safely
local gruvbox_status, gruvbox = pcall(require, "gruvbox")
if gruvbox_status then
	gruvbox.setup({
		contrast = "", -- "hard", "soft" or "" (medium)
	})
end

local status, _ = pcall(vim.cmd, "colorscheme gruvbox")

if not status then
	print("colorscheme not found")
	return
end
