local image_vaults = {
	"/home/wsad1/ShareHenya/obsidian notes",
	"/home/wsad1/ShareHenya/obsidian notes/woohenya",
	"/home/wsad1/Documents/Obsidian Vault",
}

local image_dirs = {
	"attachments",
	"img",
	"images",
	"assets",
	"media",
	"90_Archive/Trash/unknow",
}

local dashboard_header = {
	"████    ████   ████████   ████████  ████    ████  ████████",
	"████    ████   ████████   ████████  ████    ████  ████████",
	" ███    ███       ██      ██        ████    ████       ██ ",
	" ████  ████       ██      ██        ████    ████      ██  ",
	"  ███  ███        ██      ████████  ████    ████     ██   ",
	"   ██████         ██            ██  ████    ████    ██    ",
	"    ████       ████████   ████████  ████████████   ██     ",
	"     ██        ████████   ████████   ██████████    ██     ",
}

local dashboard_header_hl = {
	"EverforestHeaderGreen",
	"EverforestHeaderAqua",
	"EverforestHeaderYellow",
	"EverforestHeaderGrey",
	"EverforestHeaderGreen",
	"EverforestHeaderAqua",
	"EverforestHeaderYellow",
	"EverforestHeaderGrey",
}

local dashboard_separator =
	"━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

local function readable(path)
	return path and vim.fn.filereadable(path) == 1
end

local function resolve_obsidian_image(file, src)
	if src:find("^%w%w+://") or src:find("^data:") then
		return nil
	end

	src = src:gsub("^<", ""):gsub(">$", "")

	local candidates = {}
	if vim.startswith(src, "/") then
		candidates[#candidates + 1] = src
	end

	local file_dir = vim.fn.fnamemodify(file, ":p:h")
	candidates[#candidates + 1] = file_dir .. "/" .. src

	for _, dir in ipairs(image_dirs) do
		candidates[#candidates + 1] = file_dir .. "/" .. dir .. "/" .. src
	end

	for _, vault in ipairs(image_vaults) do
		candidates[#candidates + 1] = vault .. "/" .. src
		for _, dir in ipairs(image_dirs) do
			candidates[#candidates + 1] = vault .. "/" .. dir .. "/" .. src
		end
	end

	for _, path in ipairs(candidates) do
		if readable(path) then
			return vim.uv.fs_realpath(path) or path
		end
	end

	return nil
end

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	keys = {
		{
			"<leader>ih",
			function()
				Snacks.image.hover()
			end,
			desc = "Image Hover",
		},
	},
	init = function()
		vim.api.nvim_set_hl(0, "EverforestHeaderGreen", { fg = "#a7c080", bold = true })
		vim.api.nvim_set_hl(0, "EverforestHeaderAqua", { fg = "#83c092", bold = true })
		vim.api.nvim_set_hl(0, "EverforestHeaderYellow", { fg = "#dbbc7f", bold = true })
		vim.api.nvim_set_hl(0, "EverforestHeaderGrey", { fg = "#d3c6aa", bold = true })
		vim.api.nvim_set_hl(0, "EverforestHeaderDim", { fg = "#859289" })
	end,
	opts = {
		image = {
			enabled = true,
			math = {
				enabled = false,
			},
			resolve = resolve_obsidian_image,
			img_dirs = image_dirs,
			doc = {
				enabled = true,
				inline = true,
				float = true,
				max_width = 80,
				max_height = 30,
			},
			convert = {
				notify = true,
			},
		},
		dashboard = {
			width = 72,
			sections = {
				function()
					local items = {
						{
							align = "center",
							text = { { "VISU7", hl = "EverforestHeaderDim" } },
						},
						{
							align = "center",
							text = { { dashboard_separator, hl = "EverforestHeaderGreen" } },
							padding = 1,
						},
					}
					for index, line in ipairs(dashboard_header) do
						items[#items + 1] = {
							align = "center",
							text = { { line, hl = dashboard_header_hl[index] } },
						}
					end
					items[#items + 1] = {
						align = "center",
						text = { { dashboard_separator, hl = "EverforestHeaderYellow" } },
						padding = 1,
					}
					return items
				end,
				{ section = "keys", gap = 1, padding = 1 },
				function()
					local ok, lazy_stats = pcall(require, "lazy.stats")
					if not ok then
						return { align = "center", text = { { "Loading...", hl = "Comment" } } }
					end
					local stats = lazy_stats.stats()
					local ms = string.format("%.2f", stats.startuptime)
					return {
						align = "center",
						text = {
							{ " Visu7 ", hl = "Title" },
							{ stats.loaded .. "/" .. stats.count, hl = "Number" },
							{ " plugins ", hl = "Comment" },
							{ ms .. "ms ", hl = "String" },
						},
					}
				end,
			},
			preset = {
				pick = nil,
				keys = {
					{ icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
					{
						icon = " ",
						key = "g",
						desc = "Live Grep",
						action = ":lua Snacks.dashboard.pick('live_grep')",
					},
					{
						icon = " ",
						key = "r",
						desc = "Recent Files",
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{
						icon = " ",
						key = "c",
						desc = "Config",
						action = ":lua Snacks.dashboard.pick('files', { cwd = vim.fn.stdpath('config') })",
					},
					{ icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
		},
	},
}
