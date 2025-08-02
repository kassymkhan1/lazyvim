return {
  "brianhuster/autosave.nvim",
  opts = {
    enabled = true, -- включить автосохранение
    execution_message = {
      message = function()
        return ("AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S"))
      end,
      dim = 0.18, -- прозрачность
      clean_timer = 1250, -- сколько миллисекунд показывать сообщение
    },
    events = { "InsertLeave", "TextChanged" }, -- когда сохранять
    conditions = {
      exists = true,
      filename_is_not = {},
      filetype_is_not = {},
      modifiable = true,
    },
    write_all_buffers = false, -- если true — сохраняет все буферы
    debounce_delay = 135, -- задержка перед сохранением
  },
}
