---@diagnostic disable: undefined-global
return {
	-- lazy.nvim
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		keys = {
			{
				"<leader>ff",
				function()
					Snacks.picker.smart({
						multi = { "buffers", "files" },
						matcher = {
							sort_empty = true,
							filename_bonus = true,
							file_pos = true,
							cwd_bonus = true,
							frecency = true,
						},
						on_show = function() -- starts in normal mode
							vim.cmd.stopinsert()
						end,
					})
				end,
				desc = "files",
			},
			{
				"<leader>fg",
				function()
					Snacks.picker.grep({
						layout = "dropdown",
					})
				end,
				desc = "grep",
				--preset = "default",
			},
			{
				"<leader>fd",
				function()
					Snacks.picker.diagnostics({
						on_show = function() -- starts in normal mode
							vim.cmd.stopinsert()
						end,
					})
				end,
				desc = "diagnostics",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers({
						on_show = function() -- starts in normal mode
							vim.cmd.stopinsert()
						end,
					})
				end,
				desc = "buffers",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.lsp_references({
						on_show = function() -- starts in normal mode
							vim.cmd.stopinsert()
						end,
					})
				end,
				desc = "references",
			},
		},
		opts = {
			indent = {
				enabled = true,
				only_scope = true,
			},
			input = {
				enabled = true,
			},
			picker = {
				enabled = true,
				layout = {
					preset = "ivy_split",
				},
			},
		},
	},
}
