--make it so that tabs and spaces are as desired
--add new keymaps
--add treesitter, plenary, telescope
--make command line how it was
vim.api.nvim_create_augroup("OverrideCtrlLInNetrw", { clear = true })

-- Suppress all startup warnings and messages
vim.cmd([[
  " Disable all messages at startup
  silent! echo ""
]])

-- Override vim.notify to ignore warnings
vim.notify = function(msg, level, opts)
  -- ignore all messages printed at startup
  return
end

require("config.lazy")

if true then
    print "much better"
end

local todo_float = require("plugins.floatTODO")
todo_float.setup({
    target_file = "/home/igorl/notes/vault/TODO.md",
    target_folder = "/home/igorl/notes/vault"
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = "*.md",
    callback = function()
	vim.bo.filetype = "markdown"
    end,
})
-- Prevent delete operation from saving to any register
-- Send deleted content to register 'a'
vim.api.nvim_set_keymap('n', 'd', '"ad', { noremap = true, silent = true })
vim.api.nvim_set_keymap('v', 'd', '"ad', { noremap = true, silent = true })

vim.opt.clipboard = "unnamedplus"

vim.opt.termguicolors = true
vim.g.loaded_man = 1
vim.wo.number = true
vim.wo.relativenumber = true
vim.opt.ttimeoutlen = 0
vim.opt.shiftwidth = 4
