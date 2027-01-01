vim.g.loaded_nvim_dir_plugin = 1
vim.g.mapleader = " "

vim.o.cmdheight = 1
vim.o.confirm = true
vim.o.cursorline = true
vim.o.ff = "unix"
vim.o.guicursor = ""
vim.o.ignorecase = true
vim.o.list = true
vim.o.number = false
vim.o.scrolloff = 10
vim.o.showtabline = 2
vim.o.signcolumn = "yes"
vim.o.smartcase = true
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.swapfile = false
vim.o.textwidth = 0

-- enable inline diagnostics
-- vim.diagnostic.config({ virtual_text = true })

-- hide built-in themes
vim.opt.wildignore:append("*/runtime/colors/*")

if vim.fn.has("win32") == 1 then
  vim.o.completeslash = "slash"
  vim.o.shell = "powershell.exe"
  vim.o.shellcmdflag = "-NoLogo -NoProfile -Command"
  vim.o.shellslash = true
  vim.o.shellxquote = ""

  if os.getenv("MSYSTEM") then
    vim.g.netrw_cygwin = 1
    vim.o.shellcmdflag = "-c"
  end
end
