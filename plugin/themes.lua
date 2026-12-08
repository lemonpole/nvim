vim.pack.add({ "https://github.com/ellisonleao/gruvbox.nvim" })
vim.pack.add({ "https://github.com/navarasu/onedark.nvim" })
vim.pack.add({ "https://github.com/vimcolorschemes/olive-crt.nvim" })
vim.pack.add({ "https://github.com/neanias/everforest-nvim" })
vim.pack.add({ "https://github.com/AlexvZyl/nordic.nvim" })
vim.pack.add({ "https://github.com/zaldih/themery.nvim" })

require("themery").setup({
  -- @todo: remove once fixed upstream (https://github.com/zaldih/themery.nvim/issues/48)
  themeConfigFile = "c:\\v:null",

  themes = { "default", "onedark", "olive-crt", "everforest", "nordic" },
})
