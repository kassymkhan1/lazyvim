-- Maintained community fork of epwalsh/obsidian.nvim (the original is archived)
local vault = vim.fn.expand("~/obsidian-vault/My")

return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  -- only load when the vault exists, otherwise setup errors on startup
  cond = vim.fn.isdirectory(vault) == 1,
  ft = "markdown",
  cmd = "Obsidian",
  keys = {
    {
      "gf",
      function()
        if require("obsidian.api").cursor_link() then
          return "<cmd>Obsidian follow_link<CR>"
        end
        return "gf"
      end,
      expr = true,
      ft = "markdown",
      desc = "Follow link",
    },
  },
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false, -- use `:Obsidian <subcommand>` instead of `:ObsidianXxx`
    workspaces = {
      { name = "My", path = vault },
    },

    -- сохраняем новые заметки в подпапку nvim/
    note_path_func = function(spec)
      local path = spec.dir / "nvim" / tostring(spec.id)
      return path:with_suffix(".md")
    end,

    note_id_func = function(title)
      local suffix = ""
      if title ~= nil then
        suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
      else
        for _ = 1, 4 do
          suffix = suffix .. string.char(math.random(65, 90))
        end
      end
      return tostring(os.time()) .. "-" .. suffix
    end,

    link = { style = "wiki" },

    picker = { name = "snacks.pick" },

    templates = {
      folder = "templates", -- ~/obsidian-vault/My/templates/
      date_format = "%Y-%m-%d-%a",
      time_format = "%H:%M",
    },

    frontmatter = {
      func = function(note)
        local out = { id = note.id, aliases = note.aliases, tags = note.tags }
        if note.metadata ~= nil then
          for k, v in pairs(note.metadata) do
            out[k] = v
          end
        end
        return out
      end,
    },

    open = { use_advanced_uri = true },
  },
}
