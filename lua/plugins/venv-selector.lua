-- Extends the venv-selector spec from LazyVim's python extra
return {
  "linux-cultist/venv-selector.nvim",
  opts = {
    options = {
      picker = "snacks",
    },
  },
  keys = {
    { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" },
  },
}
