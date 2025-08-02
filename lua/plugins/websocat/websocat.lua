-- lua/websocat.lua

local M = {}

local Terminal = require("toggleterm.terminal").Terminal

local ws_term = nil

-- Создание плавающего терминала
local function create_floating_terminal(cmd)
  return Terminal:new({
    cmd = cmd,
    hidden = true,
    direction = "float",
    float_opts = {
      border = "curved",
      width = math.floor(vim.o.columns * 0.8),
      height = math.floor(vim.o.lines * 0.8),
    },
    close_on_exit = false,
    on_exit = function()
      ws_term = nil
      vim.notify("[websocat.nvim] Соединение закрыто", vim.log.levels.INFO)
    end,
  })
end

-- Подключиться к WebSocket URL
function M.connect(url)
  if not url or url == "" then
    vim.notify("[websocat.nvim] URL не указан", vim.log.levels.ERROR)
    return
  end

  if vim.fn.executable("websocat") == 0 then
    vim.notify("[websocat.nvim] websocat не установлен!", vim.log.levels.ERROR)
    return
  end

  if ws_term ~= nil then
    vim.notify("[websocat.nvim] Соединение уже открыто", vim.log.levels.WARN)
    return
  end

  ws_term = create_floating_terminal("websocat " .. url)
  ws_term:toggle()
end

-- Отправить файл в WebSocket
function M.send_file(filepath)
  if not filepath or filepath == "" then
    vim.notify("[websocat.nvim] Путь к файлу не указан", vim.log.levels.ERROR)
    return
  end

  if vim.fn.executable("websocat") == 0 then
    vim.notify("[websocat.nvim] websocat не установлен!", vim.log.levels.ERROR)
    return
  end

  ws_term = create_floating_terminal("websocat - < " .. filepath)
  ws_term:toggle()
end

-- Live Mode: ручной ввод сообщений
function M.live(url)
  if not url or url == "" then
    vim.notify("[websocat.nvim] URL не указан для Live Mode", vim.log.levels.ERROR)
    return
  end

  if vim.fn.executable("websocat") == 0 then
    vim.notify("[websocat.nvim] websocat не установлен!", vim.log.levels.ERROR)
    return
  end

  ws_term = create_floating_terminal("websocat -E " .. url)
  ws_term:toggle()
end

-- Закрыть соединение
function M.close()
  if ws_term ~= nil then
    ws_term:close()
    ws_term = nil
    vim.notify("[websocat.nvim] Соединение закрыто вручную", vim.log.levels.INFO)
  else
    vim.notify("[websocat.nvim] Нет активного соединения", vim.log.levels.WARN)
  end
end

-- Создание пользовательских команд
function M.setup()
  vim.api.nvim_create_user_command("WebsocatConnect", function(opts)
    M.connect(opts.args)
  end, { nargs = 1, complete = "file" })

  vim.api.nvim_create_user_command("WebsocatSendFile", function(opts)
    M.send_file(opts.args)
  end, { nargs = 1, complete = "file" })

  vim.api.nvim_create_user_command("WebsocatLive", function(opts)
    M.live(opts.args)
  end, { nargs = 1, complete = "file" })

  vim.api.nvim_create_user_command("WebsocatClose", function()
    M.close()
  end, {})
end

return M
