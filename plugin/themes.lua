vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })
vim.pack.add({ "https://github.com/navarasu/onedark.nvim" })
vim.pack.add({ "https://github.com/vimcolorschemes/olive-crt.nvim" })
vim.pack.add({ "https://github.com/neanias/everforest-nvim" })
vim.pack.add({ "https://github.com/AlexvZyl/nordic.nvim" })

require("onedark").setup({
  style = "darker",
})

vim.cmd.colorscheme("nordic")
