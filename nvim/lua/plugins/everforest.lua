return {
	"neanias/everforest-nvim",
	priority = 1000,
	lazy = false,
	opts = {
		background = "medium",
		transparent_background_level = 2,
		italics = false,
		on_highlights = function(hl)
			hl.Cursor = { fg = "#2d353b", bg = "#dbbc7f" }
			hl.lCursor = { fg = "#2d353b", bg = "#dbbc7f" }
			hl.CursorIM = { fg = "#2d353b", bg = "#dbbc7f" }
			hl.TermCursor = { fg = "#2d353b", bg = "#dbbc7f" }
			hl.TermCursorNC = { fg = "#2d353b", bg = "#dbbc7f" }
		end,
	},
	config = function(_, opts)
		require("everforest").setup(opts)
	end,
}
