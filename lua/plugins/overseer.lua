return {
  "stevearc/overseer.nvim",
  opts = {},
  cmd = { "OverseerToggle", "OverseerRun", "OverseerRestart" },
  keys = {
    { "<leader>tt", "<cmd>OverseerToggle<CR>", desc = "Overseer: toggle task window" },
    { "<leader>tr", "<cmd>OverseerRun<CR>", desc = "Overseer: run task" },
  },
}
