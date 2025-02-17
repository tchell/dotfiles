--set runtimepath^=~/.vim runtimepath+=~/.vim/after
--let &packpath = &runtimepath
--source ~/.vimrc
-- set <space> as leader key
-- must happen before loading plugins
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if a nerd font is installed/used in the terminal
--vim.g.have_nerd_font = false

-- turn on line numbers
--vim.opt.number = true
-- or relative numbers
vim.opt.relativenumber = true

-- mouse mode 
vim.opt.mouse = 'a'

-- don't show the mode
vim.opt.showmode = false

-- sync vim & os clipboard
--[[
vim.shedule(function()
	vim.opt.clipboard = 'unnamedplus'
end)
--]]

-- enable break indent
vim.opt.breakindent = true

-- save undo history
vim.opt.undofile = true

-- case-insensitive seach unless specifying \C or capital letters in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- keep signcolumn on
vim.opt.signcolumn = 'yes'

-- decrease update time
vim.opt.updatetime = 250

-- decrease mapped sequence wait time
vim.opt.timeoutlen = 300

-- configure how new splits are opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- display certain whitespace chars differently
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- preview substitutions
vim.opt.inccommand = 'split'

-- show line cursor is on
vim.opt.cursorline = true

-- keep a certain number of lines above/below the cursor
vim.opt.scrolloff = 25

-- clear highlights in search on <Esc>
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- exit terminal mode 
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- make split navigation easier
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to left split' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to right split' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to lower split' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to upper split' })

-- [[ Basic Autocommands ]]
-- see : help lua-guide-autocommands
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking text',
	group = vim.api.nvim_create_augroup('kickstart-highlight-yank', {clear = true}),
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- [[ Install lazy.nvim plugin manager ]]
-- see `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
	local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
	if vim.v.shell_error ~= 0 then
		error('Error cloning lazy.nvim:\n' .. out)
	end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
-- to check plugin status run
-- 	:Lazy update
-- install other plugins here:
require('lazy').setup({
	-- plugins can be added with a github repo name
	'tpope/vim-sleuth', -- detect tabstop and shiftwidth automatically
  -- plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- use `opts = {}` to force a plugin to be loaded.
  --

  -- here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`. This is equivalent to the following Lua:
  --    require('gitsigns').setup({ ... })
  --
  -- see `:help gitsigns` to understand what the configuration keys do
  { -- adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },
})
