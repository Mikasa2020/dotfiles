return {
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			opts.completion = opts.completion or {}
			opts.completion.menu = opts.completion.menu or {}
			opts.completion.menu.winblend = 25
			opts.completion.documentation = opts.completion.documentation or {}
			opts.completion.documentation.window = opts.completion.documentation.window or {}
			opts.completion.documentation.window.winblend = 25

			opts.keymap = opts.keymap or {}
			opts.keymap["<CR>"] = false
			opts.keymap["<Tab>"] = {
				"select_and_accept",
				LazyVim.cmp.map({ "snippet_forward", "ai_nes", "ai_accept" }),
				"fallback",
			}
		end,
	},
}
