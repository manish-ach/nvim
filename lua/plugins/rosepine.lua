return {
	"rose-pine/neovim",
	name = "rose-pine",
	config = function()
		require("rose-pine").setup({
			variant = "main", -- base bg #191724, matches ghostty
			dark_variant = "main",
			styles = {
				transparency = false,
			},
		})
		-- Inside Rex, use colors/ansi-bold.lua instead: it draws with the
		-- terminal's own palette and background, so Neovim follows Rex's
		-- light and dark themes. Everywhere else keeps Rosé Pine.
		if vim.env.TERM_PROGRAM == "rex" then
			vim.cmd("colorscheme ansi-bold")
		else
			vim.cmd("colorscheme rose-pine")
		end
	end,
}
