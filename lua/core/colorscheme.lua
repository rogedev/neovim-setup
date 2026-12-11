-- Neovim's built-in default scheme; with termguicolors off it draws with the
-- terminal's 16 ANSI colors, so it follows whatever theme Ghostty uses.
local status, _ = pcall(vim.cmd, "colorscheme default")

if not status then
	print("colorscheme not found")
	return
end
