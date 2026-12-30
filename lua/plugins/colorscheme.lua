-- Only tokyonight (base of core.walltheme) loads at startup; <leader>fs loads the rest.
return {
	{ "dracula/vim", lazy = true, priority = 1000 },
	{ "catppuccin/nvim", lazy = true, priority = 1000 },
	{ "sainnhe/sonokai", lazy = true, priority = 1000 },
	{ "sickill/vim-monokai", lazy = true, priority = 1000 },
	{ "edeneast/nightfox.nvim", lazy = true, priority = 1000 },
	{ "Shatur/neovim-ayu", lazy = true, priority = 1000 },
	{ "tomasr/molokai", lazy = true, priority = 1000 },
	{ "glepnir/oceanic-material", lazy = true, priority = 1000 },
	{ "thedenisnikulin/vim-cyberpunk", lazy = true, priority = 1000 },
	{ "adrian5/oceanic-next-vim", lazy = true, priority = 1000 },
	{ "nlknguyen/papercolor-theme", lazy = true, priority = 1000 },
	{ "nonetallt/vim-neon-dark", lazy = true, priority = 1000 },
	{ "rebelot/kanagawa.nvim", lazy = true, priority = 1000 },
	{ "sainnhe/edge", lazy = true, priority = 1000 },
	{ "sainnhe/gruvbox-material", lazy = true, priority = 1000 },
	{ "luisiacc/gruvbox-baby", lazy = true, priority = 1000 },
	{ "jacoborus/tender.vim", lazy = true, priority = 1000 },
	{ "nyoom-engineering/oxocarbon.nvim", lazy = true, priority = 1000 },
	{ "AhmedAbdulrahman/aylin.vim", lazy = true, priority = 1000 },
	{ "pineapplegiant/spaceduck", lazy = true, priority = 1000 },
	{ "jaredgorski/spacecamp", lazy = true, priority = 1000 },
	{ "patstockwell/vim-monokai-tasty", lazy = true, priority = 1000 },
	{ "ray-x/aurora", lazy = true, priority = 1000 },
	{ "rmehri01/onenord.nvim", lazy = true, priority = 1000 },
	{ "craftzdog/solarized-osaka.nvim", lazy = true, priority = 1000 },
	{ "projekt0n/github-nvim-theme", lazy = true, priority = 1000 },
	{ "xero/miasma.nvim", lazy = true, priority = 1000 },
	{ "sainnhe/everforest", lazy = true, priority = 1000 },
	{ "tiagovla/tokyodark.nvim", lazy = true, priority = 1000 },
	{ "marko-cerovac/material.nvim", lazy = true, priority = 1000 },
	-- { "dunstontc/vim-vscode-theme", name = "vim-vscode", lazy = true, priority = 1000 },
	{ "bluz71/vim-nightfly-colors", name = "nightfly", lazy = true, priority = 1000 },
	{ "bluz71/vim-moonfly-colors", name = "moonfly", lazy = true, priority = 1000 },
	{ "rose-pine/neovim", name = "rose-pine", lazy = true, priority = 1000 },
	{ "srcery-colors/srcery-vim", name = "srcery", lazy = true, priority = 1000 },
	{
		"Mofiqul/vscode.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			transparent = false,
		},
	},
	{
		"zootedb0t/citruszest.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			option = {
				transparent = true,
				bold = false,
				italics = true,
			},
		},
	},
	{
		"eldritch-theme/eldritch.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			transparent = true,
		},
	},
	{
		"navarasu/onedark.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			style = "darker", -- Options: 'darker', 'warmer', 'cooler', 'deep', 'warm', 'light'
			transparent = false, -- Enable transparent background
			term_colors = true, -- Enable terminal colors
			ending_tildes = true, -- Show ending tildes
			highlights = {}, -- Override default highlights
		},
	},
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
		},
	},
	{
		"ellisonleao/gruvbox.nvim",
		lazy = true,
		priority = 1000,
		opts = {
			transparent = true,
		},
	},
	{
		"0xstepit/flow.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("flow").setup({
				transparent = true, -- Set transparent background.
				fluo_color = "pink", --  Fluo color: pink, yellow, orange, or green.
				mode = "normal", -- Intensity of the palette: normal, bright, desaturate, or dark. Notice that dark is ugly!
				aggressive_spell = false, -- Display colors for spell check.
			})
		end,
	},
	{
		"loctvl842/monokai-pro.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("monokai-pro").setup({
				terminal_colors = true,
				devicons = true, -- highlight the icons of `nvim-web-devicons`
				italic_comments = true,
				filter = "spectrum", -- classic | octagon | pro | machine | ristretto | spectrum
			})
		end,
	},
	{
		"uloco/bluloco.nvim",
		lazy = true,
		priority = 1000,
		dependencies = { "rktjmp/lush.nvim" },
		config = function()
			require("bluloco").setup({
				style = "auto", -- "auto" | "dark" | "light"
				transparent = true,
				italics = true,
				terminal = vim.fn.has("gui_running") == 1, -- bluoco colors are enabled in gui terminals per default.
				guicursor = true,
			})
		end,
	},
	{
		"AlexvZyl/nordic.nvim",
		lazy = true,
		priority = 1000,
	},
	{
		"maxmx03/fluoromachine.nvim",
		lazy = true,
		priority = 1000,
		config = function()
			require("fluoromachine").setup({
				glow = false,
				-- theme = 'retrowave',
				-- theme = 'delta',
				theme = "fluoromachine",
				--transparent = 'full'
			})
		end,
	},
}
