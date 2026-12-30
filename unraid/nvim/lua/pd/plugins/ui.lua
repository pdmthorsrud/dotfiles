-- Rosé Pine colours and the bubble statusline, plus the hostname so it is
-- obvious when a window is on the server and not on the Mac.
local colors = {
  bg      = '#191724', -- editor background (bubbles float on it)
  bgdark  = '#191724', -- text inside the bubbles
  fg      = '#908caa',
  surface = '#403d52', -- middle bubbles (= nvim selection / cursorline)
  purple  = '#c4a7e7',
  yellow  = '#f6c177',
  cyan    = '#9ccfd8',
  red     = '#eb6f92',
  orange  = '#ebbcba',
}

-- mode colours: iris normal, gold insert, foam visual, love replace, rose command
local bubbles_theme = {
  normal = {
    a = { fg = colors.bgdark, bg = colors.purple, gui = 'bold' },
    b = { fg = colors.fg, bg = colors.surface },
    c = { fg = colors.fg, bg = colors.bg },
  },

  insert  = { a = { fg = colors.bgdark, bg = colors.yellow, gui = 'bold' } },
  visual  = { a = { fg = colors.bgdark, bg = colors.cyan,   gui = 'bold' } },
  replace = { a = { fg = colors.bgdark, bg = colors.red,    gui = 'bold' } },
  command = { a = { fg = colors.bgdark, bg = colors.orange, gui = 'bold' } },

  inactive = {
    a = { fg = colors.fg, bg = colors.bg },
    b = { fg = colors.fg, bg = colors.bg },
    c = { fg = colors.fg, bg = colors.bg },
  },
}

return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            require("rose-pine").setup({ variant = "main", styles = { transparency = true } })
            vim.cmd.colorscheme("rose-pine")
            vim.api.nvim_set_hl(0, "SnacksPickerTree", { link = "Comment" })
            vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#f6c177", bold = true })
            for _, g in ipairs({ "PathHidden", "PathIgnored", "GitStatusUntracked", "GitStatusIgnored" }) do
                vim.api.nvim_set_hl(0, "SnacksPicker" .. g, { fg = "#908caa" })
            end
        end,
    },
    { "nvim-tree/nvim-web-devicons", opts = { default = true } },
    {
        "nvim-lualine/lualine.nvim",
        opts = {
          options = {
            theme = bubbles_theme,
            component_separators = '|',
            section_separators = { left = '', right = '' },
          },
          sections = {
            lualine_a = {
              { 'mode', separator = { left = '' }, right_padding = 2 },
            },
            lualine_b = { 'filename' },
            lualine_c = { 'fileformat' },
            lualine_x = {},
            lualine_y = { function() return vim.uv.os_gethostname() end, 'filetype', 'progress' },
            lualine_z = {
              { 'location', separator = { right = '' }, left_padding = 2 },
            },
          },
          inactive_sections = {
            lualine_a = { 'filename' },
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = { 'location' },
          },
          tabline = {},
          extensions = {},
        },
    },
}
