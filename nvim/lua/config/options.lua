vim.cmd([[set mouse=]])
vim.cmd([[set noswapfile]])
vim.cmd([[hi @lsp.type.number gui=bold]])
vim.cmd([[set completeopt+=menuone,noselect,popup]])

vim.g.mapleader = " "
-- MacTeX installs to /Library/TeX/texbin, which is not on PATH for GUI-launched
-- nvim. Prepend it so VimTeX can find latexmk regardless of how nvim started.
local texbin = "/Library/TeX/texbin"
if vim.fn.isdirectory(texbin) == 1 and not vim.env.PATH:find(texbin, 1, true) then
	vim.env.PATH = texbin .. ":" .. vim.env.PATH
end

-- Skim is the macOS-native PDF viewer with first-class VimTeX SyncTeX support
-- (forward + reverse search). No D-Bus, no dotool.
vim.g.vimtex_view_method = "skim"
-- Bring Skim to the front when opening/syncing, and revert the open document
-- so freshly compiled PDFs are reloaded.
vim.g.vimtex_view_skim_activate = 1
vim.g.vimtex_view_skim_sync = 1

vim.opt.winborder = "rounded"
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.showtabline = 0
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartindent = true
vim.opt.termguicolors = true
vim.opt.undofile = true
vim.opt.number = true
vim.wo.relativenumber = true
vim.opt.clipboard = "unnamedplus"
vim.opt.scrolloff = 999

vim.g.maplocalleader = ","
