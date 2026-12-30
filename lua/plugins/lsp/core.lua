return {
	{
		"neovim/nvim-lspconfig",
		lazy = false,
	},
	{
		"onsails/lspkind.nvim",
	},
	{
		"mason-org/mason-lspconfig.nvim",
		version = "^1.0.0",
	},
	{
		"mason-org/mason.nvim",
		version = "^1.0.0",
		dependencies = {
			"mason-org/mason-lspconfig.nvim",
			"nvim-lua/plenary.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			local lsp_util = require("plugins.lsp.util")
			local mason_lspconfig = require("mason-lspconfig")

			require("mason").setup({
				registries = {
					"github:mason-org/mason-registry",
					"github:Crashdummyy/mason-registry",
				},
			})

			mason_lspconfig.setup({
				ensure_installed = vim.tbl_keys(lsp_util.servers),
				automatic_installation = true,
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)

					if not client then
						return
					end

					if client.name == "tsc" then
						client.server_capabilities.documentFormattingProvider = false
					end

					lsp_util.on_attach(client, args.buf)
				end,
			})

			mason_lspconfig.setup_handlers({
				function(server_name)
					local config = vim.tbl_deep_extend("force", {
						capabilities = lsp_util.capabilities,
						settings = lsp_util.servers[server_name],
					}, lsp_util.configs[server_name] or {})

					vim.lsp.config(
						server_name,
						config
					)
					vim.lsp.enable(server_name)
				end,
			})

			-- TypeScript 7 native server; mason-lspconfig v1 does not know it.
			if not require("mason-registry").is_installed("tsc") then
				vim.cmd("MasonInstall tsc")
			end
			vim.lsp.config("tsc", {
				capabilities = lsp_util.capabilities,
				-- The lspconfig defaults run the project's node_modules/.bin/tsc, which is unsafe in untrusted repos.
				cmd = { vim.fn.stdpath("data") .. "/mason/bin/tsc", "--lsp", "--stdio" },
				root_dir = function(bufnr, on_dir)
					local lockfiles = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }
					on_dir(vim.fs.root(bufnr, { lockfiles, ".git" }) or vim.fn.getcwd())
				end,
			})
			vim.lsp.enable("tsc")
		end,
	},
	{
		"antosha417/nvim-lsp-file-operations",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-tree.lua",
		},
		config = function()
			require("lsp-file-operations").setup()
		end,
	},
}
