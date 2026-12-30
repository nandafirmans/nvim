return {
	{
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					javascript = { "prettierd", "eslint_d", stop_after_first = true },
					javascriptreact = { "prettierd", "eslint_d", stop_after_first = true },
					typescript = { "prettierd", "eslint_d", stop_after_first = true },
					typescriptreact = { "prettierd", "eslint_d", stop_after_first = true },
					css = { "prettierd", "prettier", stop_after_first = true },
					less = { "prettierd", "prettier", stop_after_first = true },
					scss = { "prettierd", "prettier", stop_after_first = true },
					html = { "prettierd", "prettier", stop_after_first = true },
					json = { "prettierd", "prettier", stop_after_first = true },
					markdown = { "prettierd", "prettier", stop_after_first = true },
					go = { "gofmt", "goimports", "goimports-reviser", "golines" },
					razor = { "superhtml" },
					cs = { "csharpier_extend" },
					csproj = { "csharpier_extend" },
					xml = { "xmllint" },
				},
				formatters = {
					csharpier_extend = {
						command = "csharpier",
						args = {
							"format",
							"--write-stdout",
						},
						to_stdin = true,
					},
				},
				-- format_on_save = {
				-- 	timeout_ms = 500,
				-- 	lsp_format = "first",
				-- 	filter = function(client)
				-- 		return client.name == "eslint"
				-- 	end,
				-- },
			})

			vim.keymap.set("n", "<A-F>", function()
				require("conform").format({ async = true })
			end, {
				desc = "[F]ormat current buffer",
			})
		end,
	},
}
