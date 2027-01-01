vim.pack.add {
  {
    src = "https://github.com/obsidian-nvim/obsidian.nvim",
    version = vim.version.range "*", -- use latest release, remove to use latest commit
  },
}

require("obsidian").setup {
  legacy_commands = false, -- this will be removed in 4.0.0
  workspaces = {
    {
      name = "holtvedt",
      path = "~/Documents/Obsidian/holtvedt-vault",
    },
  },

  -- Everything below mirrors the Obsidian app's settings

  -- New notes go in the vault root, like the app's default
  new_notes_location = "notes_subdir",

  -- File name = note title, like the app (plugin default is random zettel IDs)
  note_id_func = function(title)
    return title or tostring(os.time())
  end,

  -- Don't inject id/aliases/tags into frontmatter; your notes use Type/Status/etc.
  frontmatter = {
    enabled = false,
  },

  daily_notes = {
    folder = "1 Daily",
    date_format = "YYYY-MM-DD",
    template = "Daily Template.md",
    default_tags = {}, -- plugin adds a "daily-notes" tag by default
    workdays_only = false, -- otherwise :Obsidian tomorrow skips weekends
  },

  templates = {
    folder = "99 Templates",
  },

  attachments = {
    folder = "98 Attachments",
  },
}

-- <leader>ow: open this week's TODO note (2 Weekly/TODO-<ISO yy>-<ISO week>.md)
vim.keymap.set("n", "<leader>ow", function()
  local week = tonumber(os.date "%V") -- strip leading zero: 01 -> 1
  local file = string.format("TODO-%s-%d.md", os.date "%g", week)
  local path = vim.fs.joinpath(vim.fn.expand "~/Documents/Obsidian/holtvedt-vault", "2 Weekly", file)
  vim.cmd.edit(vim.fn.fnameescape(path))
end, { desc = "[O]bsidian this [W]eek's TODO" })

-- <leader>ot: open today's daily note (1 Daily/YYYY-MM-DD.md, created from template if missing)
vim.keymap.set("n", "<leader>ot", "<cmd>Obsidian today<cr>", { desc = "[O]bsidian [T]oday's note" })

-- <leader>op: pick an active project (Type: Project + Status: In Progress in "4 Notes")
-- Returns the values of a frontmatter property, written as "Key: value" or as a "- value" list
local function frontmatter_values(lines, key)
  local values, in_key = {}, false
  for i = 2, #lines do
    local line = lines[i]:gsub("\r$", "")
    if line:match "^%-%-%-%s*$" then break end
    local name, inline = line:match "^([%w%-_ ]+):%s*(.-)%s*$"
    if name then
      in_key = name == key
      if in_key and inline ~= "" then table.insert(values, inline) end
    elseif in_key then
      local item = line:match "^%s*%-%s+(.-)%s*$"
      if item then table.insert(values, item) end
    end
  end
  return values
end

vim.keymap.set("n", "<leader>op", function()
  local dir = vim.fs.joinpath(vim.fn.expand "~/Documents/Obsidian/holtvedt-vault", "4 Notes")
  local projects = {}
  for file, kind in vim.fs.dir(dir) do
    if kind == "file" and file:match "%.md$" then
      local lines = vim.fn.readfile(vim.fs.joinpath(dir, file), "", 40)
      if
        (lines[1] or ""):match "^%-%-%-"
        and vim.tbl_contains(frontmatter_values(lines, "Type"), "Project")
        and vim.tbl_contains(frontmatter_values(lines, "Status"), "In Progress")
      then
        table.insert(projects, (file:gsub("%.md$", "")))
      end
    end
  end

  if #projects == 0 then
    vim.notify("No projects with Status: In Progress", vim.log.levels.INFO)
    return
  end

  table.sort(projects)
  vim.ui.select(projects, { prompt = "Active projects" }, function(choice)
    if choice then vim.cmd.edit(vim.fn.fnameescape(vim.fs.joinpath(dir, choice .. ".md"))) end
  end)
end, { desc = "[O]bsidian active [P]rojects" })
