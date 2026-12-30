return {
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		config = function()
			require("copilot").setup({
				suggestion = { enabled = false },
				panel = { enabled = false },
			})
		end,
	},
	{
		"zbirenbaum/copilot-cmp",
		lazy = true, -- loaded by nvim-cmp
		dependencies = { "copilot.lua" },
		config = function()
			require("copilot_cmp").setup()
		end,
	},
	{
		"folke/sidekick.nvim",
		dependencies = {
			"stevearc/dressing.nvim", -- vim.ui.select menu
			"folke/snacks.nvim", -- default picker
		},
		opts = {
			cli = {
				mux = {
					enabled = false,
					backend = "tmux",
				},
			},
			nes = {
				enabled = false,
			},
		},
		keys = {
			{
				"<leader>oo",
				function()
					require("sidekick.cli").toggle({ focus = true })
				end,
				mode = { "n" },
				desc = "Select CLI",
			},
			{
				"<leader>O",
				function()
					require("sidekick.cli").send({
						msg = "{file}",
						filter = { installed = true },
					})
				end,
				mode = { "x", "n" },
				desc = "Send This",
			},
			{
				"<leader>oo",
				function()
					require("sidekick.cli").send({
						msg = "{selection}",
						filter = { installed = true },
					})
				end,
				mode = { "x" },
				desc = "Send Visual Selection",
			},
			{
				"<leader>op",
				function()
					require("sidekick.cli").prompt()
				end,
				mode = { "n", "x" },
				desc = "Sidekick Select Prompt",
			},
			{
				"<leader>oc",
				function()
					require("sidekick.cli").toggle({ name = "copilot", focus = true })
				end,
				mode = { "n", "x" },
				desc = "Sidekick Toggle Copilot",
			},
		},
	},
}
