return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = true,
  ft = "markdown",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "folke/snacks.nvim",
  },
  opts = {
    -- use `:Obsidian <subcommand>`; the old `:ObsidianX` commands go away in 4.0
    legacy_commands = false,

    workspaces = {
      {
        name = "work",
        path = "~/personal/amygdala/cerebrum/work",
      },
      {
        name = "personal",
        path = "~/personal/amygdala/cerebellum",
      },
    },

    picker = {
      name = "telescope.nvim",
    },

    -- Optional, if you keep notes in a specific subdirectory of your vault.
    notes_subdir = "notes",

    log_level = vim.log.levels.INFO,

    daily_notes = {
      folder = "monthly",
      date_format = "%Y-%m",
      alias_format = "%B %Y",
      template = "1_Monthly.md",
      default_tags = { "monthly" },
    },

    -- Completion now comes from the built-in obsidian-ls LSP server.
    completion = {
      min_chars = 2,
    },

    -- Where to put new notes: "current_dir" or "notes_subdir".
    new_notes_location = "notes_subdir",

    -- Either 'wiki' or 'markdown'.
    link = {
      style = "markdown",
    },

    -- Zettelkasten-style IDs: 'My new note' -> '1657296016-my-new-note'.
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

    frontmatter = {
      -- Like the default, but without `aliases`.
      func = function(note)
        local out = {
          id = note.id,
          title = note.title,
          tags = note.tags,
        }
        -- `note.metadata` holds manually added frontmatter fields; keep them.
        if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
          for k, v in pairs(note.metadata) do
            out[k] = v
          end
        end
        return out
      end,
    },

    templates = {
      folder = "~/personal/amygdala/templates",
      date_format = "%B %-d, %Y",
      time_format = "%H:%M",
      substitutions = {},
    },

    -- How certain commands open notes: "current", "vsplit" or "hsplit".
    open_notes_in = "current",

    -- Extra syntax highlighting / extmarks (needs conceallevel 1 or 2).
    ui = {
      enable = false,
      update_debounce = 200,
      external_link_icon = { char = "", hl_group = "ObsidianExtLinkIcon" },
      reference_text = { hl_group = "ObsidianRefText" },
      highlight_text = { hl_group = "ObsidianHighlightText" },
      tags = { hl_group = "ObsidianTag" },
      hl_groups = {
        ObsidianTodo = { bold = true, fg = "#f78c6c" },
        ObsidianRightArrow = { bold = true, fg = "#f78c6c" },
        ObsidianDone = { bold = true, fg = "#89ddff" },
        ObsidianCancel = { bold = true, fg = "#ff5370" },
        ObsidianRefText = { underline = true, fg = "#c792ea" },
        ObsidianExtLinkIcon = { fg = "#c792ea" },
        ObsidianTag = { italic = true, fg = "#89ddff" },
        ObsidianHighlightText = { bg = "#75662e" },
      },
    },

    attachments = {
      -- Relative paths are relative to the vault root.
      folder = "assets/imgs",
      -- Link with the vault-relative path (absolute when outside the vault).
      ---@param path obsidian.Path
      img_text_func = function(path)
        local link_path = path:vault_relative_path() or tostring(path)
        return string.format("![%s](%s)", vim.fs.basename(link_path), link_path)
      end,
    },

    -- "native" (fast) or "yq" (robust, needs yq installed).
    yaml_parser = "native",
  },
}
