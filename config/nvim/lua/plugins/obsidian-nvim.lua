-- Notes live in SilverBullet spaces. Each workspace below is one SilverBullet
-- space, so obsidian.nvim and SilverBullet read and write the same files.
local spaces = "~/personal/silverbullet/spaces/notes"

-- SilverBullet's journal heading for a day, e.g. "# December 11, 2026".
local function day_heading(time)
  return string.format("# %s %d, %s", os.date("%B", time), tonumber(os.date("%d", time)), os.date("%Y", time))
end

-- Open this month's journal page and jump to today's heading, adding it at
-- the end of the page when it is not there yet.
local function journal_today()
  local note = require("obsidian.daily").today()
  if not note:exists() then
    note:write()
  end
  note:open({ sync = true })
  local heading = day_heading(os.time())
  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  for i, line in ipairs(lines) do
    if line == heading then
      vim.api.nvim_win_set_cursor(0, { i, 0 })
      return
    end
  end
  local tail = lines[#lines] == "" and { heading, "", "" } or { "", heading, "", "" }
  vim.api.nvim_buf_set_lines(0, -1, -1, false, tail)
  vim.api.nvim_win_set_cursor(0, { vim.api.nvim_buf_line_count(0), 0 })
end

return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = true,
  ft = "markdown",
  cmd = "Obsidian",
  keys = {
    { "<leader>oj", journal_today, desc = "Journal: today" },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "folke/snacks.nvim",
  },
  opts = {
    -- use `:Obsidian <subcommand>`; the old `:ObsidianX` commands go away in 4.0
    legacy_commands = false,

    workspaces = {
      { name = "work", path = spaces .. "/cerebrum/work" },
      { name = "personal", path = spaces .. "/cerebellum" },
      { name = "koinworks", path = spaces .. "/cerebrum/koinworks" },
    },

    -- SilverBullet keeps plugins, config and templates under Library/.
    file = {
      ignore_filters = { "Library/" },
    },

    picker = {
      name = "telescope.nvim",
    },

    notes_subdir = "notes",
    new_notes_location = "notes_subdir",

    log_level = vim.log.levels.INFO,

    -- One journal page per month: journal/2026-12.md, one `# Day` heading per day.
    daily_notes = {
      folder = "journal",
      date_format = "%Y-%m",
      alias_format = "%B %Y",
      default_tags = { "journal" },
      workdays_only = false,
    },

    -- Completion now comes from the built-in obsidian-ls LSP server.
    completion = {
      min_chars = 2,
    },

    -- SilverBullet links pages by their path from the space root: [[notes/terraform]].
    link = {
      style = "wiki",
      format = "absolute",
    },

    -- Readable file names, as SilverBullet uses: 'Rule Engine' -> 'rule-engine'.
    note_id_func = function(title, dir)
      return require("obsidian.builtin").title_id(title, dir)
    end,

    -- SilverBullet page frontmatter: tags and title, no Obsidian `id`.
    -- When the title is only the file name (journal/2026-12), the first alias
    -- ("December 2026") becomes the title. Aliases never repeat the title.
    frontmatter = {
      func = function(note)
        local out = {}
        if note.metadata ~= nil then
          for k, v in pairs(note.metadata) do
            out[k] = v
          end
        end
        local title = out.title or note.title
        local aliases = vim.tbl_filter(function(a)
          return a ~= title
        end, note.aliases or {})
        if (title == nil or title == note.id) and #aliases > 0 then
          title = table.remove(aliases, 1)
        end
        out.title = title
        out.aliases = #aliases > 0 and aliases or nil
        out.tags = note.tags
        out.id = nil
        return out
      end,
      sort = { "tags", "title", "aliases" },
    },

    -- Page templates live in SilverBullet (Library/Page Templates) and use its
    -- own syntax, so obsidian.nvim has no template folder.
    templates = {
      enabled = false,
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

    -- Images sit next to the page in assets/imgs and are linked relative to it,
    -- which is how SilverBullet resolves ![alt](assets/imgs/x.png).
    attachments = {
      folder = "./assets/imgs",
      img_text_func = function(path)
        local name = vim.fs.basename(tostring(path))
        return string.format("![%s](assets/imgs/%s)", name, require("obsidian.uri").encode(name))
      end,
    },

    -- "native" (fast) or "yq" (robust, needs yq installed).
    yaml_parser = "native",
  },
}
