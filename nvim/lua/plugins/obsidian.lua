return {
	{
		"obsidian-nvim/obsidian.nvim",
		version = "*",
		ft = "markdown",
		cmd = "Obsidian",
		keys = {
			{ "<leader>on", "<cmd>Obsidian new<cr>", desc = "New Obsidian Note" },
			{ "<leader>oo", "<cmd>Obsidian quick_switch<cr>", desc = "Open Obsidian Note" },
			{ "<leader>os", "<cmd>Obsidian search<cr>", desc = "Search Obsidian Notes" },
			{ "<leader>ot", "<cmd>Obsidian today<cr>", desc = "Today Obsidian Note" },
			{ "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian Backlinks" },
		},
		---@module 'obsidian'
		---@type obsidian.config
		opts = {
			legacy_commands = false,
			frontmatter = {
				enabled = false,
			},
			daily_notes = {
				folder = "woohenya/06_Personal/Daily_Notes",
				date_format = "YYYY-MM-DD",
			},
			workspaces = {
				{
					name = "notes",
					path = "/home/wsad1/ShareHenya/obsidian notes",
				},
				{
					name = "woohenya",
					path = "/home/wsad1/ShareHenya/obsidian notes/woohenya",
				},
				{
					name = "old",
					path = "/home/wsad1/Documents/Obsidian Vault",
				},
			},
			picker = {
				name = "snacks.picker",
			},
			attachments = {
				folder = "attachments",
			},
		},
	},
}
