-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Focus the file explorer (neo-tree is no longer part of LazyVim; snacks explorer is the default)
map("n", "<leader>o", function()
  local explorer = Snacks.picker.get({ source = "explorer" })[1]
  if explorer then
    explorer:focus()
  else
    Snacks.explorer()
  end
end, { desc = "Focus File Explorer" })
map("n", "<leader>td", function()
  require("lazydocker").toggle({ engine = "docker" })
end, { desc = "LazyDocker" })

map(
  "n",
  "<leader>xw",
  "<cmd>Trouble diagnostics win = { type = split, position=right}<cr>",
  { desc = "Workspace Diagnostics" }
)
map("n", "<leader>xc", "<cmd>Trouble close<cr>", { desc = "Workspace Diagnostics" })
map("n", "<leader>ru", function()
  require("overseer")
    .new_task({
      name = "FastAPI Dev Server",
      cmd = ".venv/bin/uvicorn",
      args = { "app.main:app", "--reload" },
      components = { "default" },
    })
    :start()
end, { desc = "Run FastAPI (uvicorn)" })

-- Focus NvimTree File Explorer
-- map("n", "<leader>fe", function()
--   require("nvim-tree").tree.focus()
-- end, { desc = "Focus File Explorer" })
