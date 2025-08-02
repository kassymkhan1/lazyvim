if true then
  return {}
end
return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "akinsho/toggleterm.nvim",
    },
    config = function()
      local actions = require("telescope.actions")
      local action_state = require("telescope.actions.state")
      local pickers = require("telescope.pickers")
      local finders = require("telescope.finders")
      local conf = require("telescope.config").values
      local Terminal = require("toggleterm.terminal").Terminal

      local tools = {
        { name = "LazyDocker", cmd = "lazydocker" },
        { name = "htop", cmd = "htop" },
        { name = "Docker Stats", cmd = "docker stats" },
        { name = "Postgres CLI (pgcli)", cmd = "pgcli" },
        { name = "Docker Compose Up", cmd = "docker-compose up" },
        { name = "Nomad Pack Run", cmd = "nomad-pack run" },
        { name = "Ansible Playbook", cmd = "ansible-playbook" },
      }

      local function launch_tool(tool)
        if vim.fn.executable(vim.split(tool.cmd, " ")[1]) == 0 then
          vim.notify(tool.name .. " не установлен!", vim.log.levels.WARN)
          return
        end

        local term = Terminal:new({
          cmd = tool.cmd,
          hidden = true,
          direction = "float",
          close_on_exit = false,
          float_opts = {
            border = "curved",
            width = math.floor(vim.o.columns * 0.9),
            height = math.floor(vim.o.lines * 0.9),
          },
        })

        term:toggle()
      end

      local function devops_launcher()
        pickers
          .new({}, {
            prompt_title = "DevOps Tools 🚀",
            finder = finders.new_table({
              results = tools,
              entry_maker = function(entry)
                return {
                  value = entry,
                  display = entry.name,
                  ordinal = entry.name,
                }
              end,
            }),
            sorter = conf.generic_sorter({}),
            attach_mappings = function(_, _)
              actions.select_default:replace(function(prompt_bufnr)
                local selection = action_state.get_selected_entry()
                actions.close(prompt_bufnr)
                launch_tool(selection.value)
              end)
              return true
            end,
            previewer = nil,
            results_title = "📦 Доступные утилиты",
            prompt_prefix = "🔍 ",
            layout_config = {
              prompt_position = "top",
              height = 0.6,
              width = 0.6,
              preview_cutoff = 120,
            },
            sorting_strategy = "ascending",
            footer = { "💡 Выберите тулзу и нажмите <Enter> для запуска" },
          })
          :find()
      end

      -- 📦 Хоткеи напрямую через vim.keymap.set
      vim.keymap.set("n", "<leader>dv", devops_launcher, { desc = "Open DevOps Launcher" })
      vim.keymap.set("n", "<leader>ld", function()
        launch_tool({ cmd = "lazydocker", name = "LazyDocker" })
      end, { desc = "LazyDocker" })
      vim.keymap.set("n", "<leader>lh", function()
        launch_tool({ cmd = "htop", name = "htop" })
      end, { desc = "htop" })
      vim.keymap.set("n", "<leader>lk", function()
        launch_tool({ cmd = "k9s", name = "k9s" })
      end, { desc = "k9s" })
      vim.keymap.set("n", "<leader>ls", function()
        launch_tool({ cmd = "docker stats", name = "Docker Stats" })
      end, { desc = "Docker Stats" })
      vim.keymap.set("n", "<leader>lp", function()
        launch_tool({ cmd = "pgcli", name = "Postgres CLI" })
      end, { desc = "Postgres CLI" })
      vim.keymap.set("n", "<leader>dc", function()
        launch_tool({ cmd = "docker-compose up", name = "Docker Compose Up" })
      end, { desc = "Docker Compose Up" })
      vim.keymap.set("n", "<leader>np", function()
        launch_tool({ cmd = "nomad-pack run", name = "Nomad Pack Run" })
      end, { desc = "Nomad Pack Run" })
      vim.keymap.set("n", "<leader>ap", function()
        launch_tool({ cmd = "ansible-playbook", name = "Ansible Playbook" })
      end, { desc = "Ansible Playbook" })
    end,
  },
}
