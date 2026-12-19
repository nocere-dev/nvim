
-- Dashboard.nvim

vim.pack.add({
  'https://github.com/nvimdev/dashboard-nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
})

-- ==========================================
-- WALLPAPER COLOURS
-- ==========================================

local function get_wallpaper_accent()
  local path = vim.fn.expand(
    "~/.config/fastfetch/themes/noctalia.jsonc"
  )

  local file = io.open(path, "r")

  if not file then
    return "#dabaf9"
  end

  local content = file:read("*a")
  file:close()

  local ok, palette = pcall(vim.json.decode, content)

  if not ok then
    return "#dabaf9"
  end

  return palette.display.color.keys or "#dabaf9"
end

-- Dashboard header colour
vim.api.nvim_set_hl(0, "DashboardHeader", {
  fg = get_wallpaper_accent(),
  bold = true,
})

-- ==========================================
-- DASHBOARD
-- ==========================================

require('dashboard').setup({
  theme = 'hyper',

  config = {
    week_header = {
      enable = true,
    },

    shortcut = {
      {
        desc = 'Find Files',
        group = 'Label',
        action = 'Telescope find_files',
        key = 'f',
      },
      {
        desc = 'Find Text',
        group = 'Label',
        action = 'Telescope live_grep',
        key = 'g',
      },
      {
        desc = 'Recent Files',
        group = 'Label',
        action = 'Telescope oldfiles',
        key = 'r',
      },
    },

    packages = {
      enable = true,
    },

    project = {
      enable = true,
      limit = 5,
    },

    mru = {
      enable = true,
      limit = 5,
    },

    footer = {
      '',
      'nocere.dev',
    },
  },
})

