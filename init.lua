require("options")
require("keymaps")
require("autocmds")

-- PLUGINS
--
-- See `:h :packadd`, `:h vim.pack`

-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd("packadd! nohlsearch")

-- Replace the built-in directory browser `dir.lua` with the legacy `netrw` plugin
vim.cmd("packadd netrw")
