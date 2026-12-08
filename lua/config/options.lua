-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.autoformat = false -- disable LazyVim format-on-save (toggle with <leader>uf)
vim.opt.wrap = true
vim.opt.swapfile = false
vim.filetype.add({
  extension = {
    foo = "python",
    nomad = "hcl",
    hcl = "hcl",
    vars = "hcl",
  },
  filename = {
    ["foofile"] = "fooscript",
  },
  pattern = {
    ["~/%.config/foo/.*"] = "fooscript",
  },
})
