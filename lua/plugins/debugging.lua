return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nicholasmata/nvim-dap-cs",
			"Cliffback/netcoredbg-macOS-arm64.nvim",
		},
		keys = {
			{
				"<leader>bt",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "DAP Toggle Breakpoint",
			},
			{
				"<leader>bc",
				function()
					require("dap").continue()
				end,
				desc = "DAP Continue",
			},
			{
				"<leader>bi",
				function()
					require("dap").step_into()
				end,
				desc = "DAP Step Into",
			},
			{
				"<leader>bo",
				function()
					require("dap").step_over()
				end,
				desc = "DAP Step Over",
			},
			{
				"<leader>bq",
				function()
					require("dap").terminate()
				end,
				desc = "DAP Terminate",
			},
			{
				"<A-B>",
				function()
					require("dapui").open()
				end,
				desc = "DAP UI Open",
			},
			{
				"<A-b>",
				function()
					require("dapui").close()
				end,
				desc = "DAP UI Close",
			},
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			local js_languages = {
				"typescript",
				"javascript",
				"typescriptreact",
				"javascriptreact",
			}

			local function refresh_dap_ui(action)
				return function()
					dapui[action]()
				end
			end

			dapui.setup()

			dap.listeners.before.attach.dapui_config = refresh_dap_ui("open")
			dap.listeners.before.launch.dapui_config = refresh_dap_ui("open")
			dap.listeners.before.event_terminated.dapui_config = refresh_dap_ui("close")
			dap.listeners.before.event_exited.dapui_config = refresh_dap_ui("close")

			dap.adapters["pwa-chrome"] = {
				type = "server",
				host = "localhost",
				port = "${port}",
				executable = {
					command = "node",
					args = {
						require("mason-registry").get_package("js-debug-adapter"):get_install_path()
							.. "/js-debug/src/dapDebugServer.js",
						"${port}",
					},
				},
			}

			for _, lang in ipairs(js_languages) do
				dap.configurations[lang] = dap.configurations[lang] or {}
				table.insert(dap.configurations[lang], {
					type = "pwa-chrome",
					request = "launch",
					name = "Launch Chrome",
					url = "http://localhost:3000",
					webRoot = vim.fn.getcwd(),
					sourceMaps = true,
				})
				table.insert(dap.configurations[lang], {
					type = "pwa-chrome",
					request = "attach",
					name = "Attach to Chrome (port 9222)",
					program = "${file}",
					cwd = vim.fn.getcwd(),
					sourceMaps = true,
					protocol = "inspector",
					port = 9222,
					webRoot = "${workspaceFolder}",
				})
			end
		end,
	},
	{
		"rcarriga/nvim-dap-ui",
		lazy = true,
		dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	},
	{
		"nicholasmata/nvim-dap-cs",
		lazy = true,
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			require("dap-cs").setup()
		end,
	},
	{
		"Cliffback/netcoredbg-macOS-arm64.nvim",
		cond = vim.fn.has("mac") == 1,
		lazy = true,
		dependencies = { "mfussenegger/nvim-dap" },
		config = function()
			require("netcoredbg-macOS-arm64").setup(require("dap"))
		end,
	},
}
