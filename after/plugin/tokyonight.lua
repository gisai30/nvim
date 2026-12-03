local status, tokyonight = pcall(require, 'tokyonight')
if (not status) then return end

tokyonight.setup {
	style = "night", -- "storm", "moon", "night", "day"
	transparent = true,
	styles = {
		comments = { italic = true },
		keywords = { italic = true },
		functions = {},
		variables = {},
	},
}

vim.cmd.colorscheme "tokyonight"
