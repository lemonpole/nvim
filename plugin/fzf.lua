vim.pack.add({
  "https://github.com/ibhagwan/fzf-lua",
})

-- fixes slowness issues on windows
if vim.fn.has("win32") == 1 then
  require("fzf-lua").setup({
    fzf_colors = true,
    defaults = {
      file_icons = false,
    },
    winopts = {
      preview = {
        layout = "vertical"
      },
    },
  })
else
  require("fzf-lua").setup({
    fzf_colors = true,
  })
end
