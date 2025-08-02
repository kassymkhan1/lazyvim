return {
  -- add gruvbox
  { "projekt0n/github-nvim-theme", name = "github-theme" },

  -- Configure LazyVim to load gruvbox
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "github_dark_dimmed",
      format = false, -- Disable LazyVim's default formatting
    },
  },
}
