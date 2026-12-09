local opt = vim.opt

opt.guifont = "Iosevka Nerd Font:h15.5"

opt.number = true
opt.relativenumber = true

opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.smartindent = true

opt.wrap = false

opt.cursorline = true
opt.guicursor = table.concat({
	"n-v-c:block-Cursor",
	"i-ci-ve:ver25-Cursor",
	"r-cr:hor20-Cursor",
	"o:hor50-Cursor",
	"a:blinkwait700-blinkoff400-blinkon250",
}, ",")

opt.mouse:append("a")

opt.clipboard:append("unnamedplus")

opt.splitright = true
opt.splitbelow = true

opt.ignorecase = true
opt.smartcase = true

opt.termguicolors = true
opt.signcolumn = "yes"

opt.list = false
opt.fillchars:append({ eob = " " })

if vim.fn.executable("fish") == 1 then
	vim.opt.shell = "fish"
end
