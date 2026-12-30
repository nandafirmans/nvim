local M = {}

M.servers = {
	emmet_ls = {},
	lua_ls = {},
	gopls = {},
	sqls = {},
	cssls = {},
	html = {},
}

local capabilities = vim.lsp.protocol.make_client_capabilities()
M.capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

local office_dir = vim.fs.normalize("~/Development/dataon") .. "/"

M.configs = {
	-- lspconfig defaults plus razor (a list here replaces the default list).
	emmet_ls = {
		filetypes = {
			"astro",
			"css",
			"eruby",
			"html",
			"htmlangular",
			"htmldjango",
			"javascriptreact",
			"less",
			"pug",
			"razor",
			"sass",
			"scss",
			"svelte",
			"templ",
			"typescriptreact",
			"vue",
		},
	},
	eslint = {
		on_init = function(client)
			if not vim.startswith((client.root_dir or "") .. "/", office_dir) then
				return
			end

			-- Editor only: skip loading the whole TS project (20s, 3.7 GB). The CLI still runs every rule.
			client.settings.useESLintClass = true
			client.settings.options = {
				overrideConfig = {
					parserOptions = { project = vim.NIL },
					rules = { ["import/no-cycle"] = "off" },
				},
			}
		end,
	},
	html = {
		filetypes = { "html", "razor" },
	},
}

M.on_attach = function() end

return M
