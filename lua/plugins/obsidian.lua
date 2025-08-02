return {
  "epwalsh/obsidian.nvim",
  event = { "BufReadPre " .. vim.fn.expand("~") .. "/obsidian-vault/My/**/*.md" },
  lazy = false,
  ft = "markdown",
  keys = {
    {
      "gf",
      function()
        if require("obsidian").util.cursor_on_markdown_link() then
          return "<cmd>ObsidianFollowLink<CR>"
        else
          return "gf"
        end
      end,
      noremap = true,
      expr = true,
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "hrsh7th/nvim-cmp",
    "nvim-telescope/telescope.nvim",
  },
  opts = {
    -- vault остаётся на уровне My
    dir = vim.fn.expand("~/obsidian-vault/My"),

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

    wiki_link_func = function(opts)
      if opts.id == nil then
        return string.format("[[%s]]", opts.label)
      elseif opts.label ~= opts.id then
        return string.format("[[%s|%s]]", opts.id, opts.label)
      else
        return string.format("[[%s]]", opts.id)
      end
    end,

    markdown_link_func = function(opts)
      return string.format("[%s](%s)", opts.label, opts.path)
    end,

    use_advanced_uri = true,
    finder = "telescope.nvim",
    mappings = {},

    templates = {
      subdir = "templates", -- также внутри ~/obsidian-vault/My/templates/
      date_format = "%Y-%m-%d-%a",
      time_format = "%H:%M",
    },

    note_frontmatter_func = function(note)
      local out = { id = note.id, aliases = note.aliases, tags = note.tags }
      if note.metadata ~= nil then
        for k, v in pairs(note.metadata) do
          out[k] = v
        end
      end
      return out
    end,

    follow_url_func = vim.ui.open or require("astronvim.utils").system_open,
  },
}
