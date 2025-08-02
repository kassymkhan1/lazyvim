if true then
  return {}
end

return {
  {
    dir = vim.fn.stdpath("config") .. "/lua/plugins/websocat",
    config = function()
      require("plugins.websocat.websocat").setup()
    end,
    dependencies = { "akinsho/toggleterm.nvim" },
  },
}
