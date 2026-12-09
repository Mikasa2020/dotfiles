local text_filetypes = { "text", "plaintex", "typst", "gitcommit", "markdown" }

local function disable_spell_for_text()
	vim.opt_local.wrap = true
	vim.opt_local.spell = false
end

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("user_text_file_options", { clear = true }),
	pattern = text_filetypes,
	callback = disable_spell_for_text,
})

vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
	group = vim.api.nvim_create_augroup("user_keep_spell_disabled_for_text", { clear = true }),
	callback = function()
		if vim.tbl_contains(text_filetypes, vim.bo.filetype) then
			disable_spell_for_text()
		end
	end,
})

local function clear_italic_highlights()
	for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
		if hl.italic and not hl.link then
			hl.italic = false
			pcall(vim.api.nvim_set_hl, 0, name, hl)
		end
	end
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("user_disable_italic_highlights", { clear = true }),
	callback = clear_italic_highlights,
})

if vim.g.colors_name then
	clear_italic_highlights()
end
