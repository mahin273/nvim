local function craftzdog_lualine_theme()
  local bg_bar = "#131b22"
  local fg_dim = "#9e9b93"
  local slate = "#2f3e4b"
  return {
    normal = {
      a = { bg = "#7eb6e6", fg = "#12181f", gui = "bold" },
      b = { bg = slate, fg = "#c5c9c5" },
      c = { bg = bg_bar, fg = fg_dim },
    },
    insert = {
      a = { bg = "#87a987", fg = "#12181f", gui = "bold" },
      b = { bg = slate, fg = "#c5c9c5" },
      c = { bg = bg_bar, fg = fg_dim },
    },
    visual = {
      a = { bg = "#e0b868", fg = "#12181f", gui = "bold" },
      b = { bg = slate, fg = "#c5c9c5" },
      c = { bg = bg_bar, fg = fg_dim },
    },
    replace = {
      a = { bg = "#e46876", fg = "#12181f", gui = "bold" },
      b = { bg = slate, fg = "#c5c9c5" },
      c = { bg = bg_bar, fg = fg_dim },
    },
    command = {
      a = { bg = "#a292a3", fg = "#12181f", gui = "bold" },
      b = { bg = slate, fg = "#c5c9c5" },
      c = { bg = bg_bar, fg = fg_dim },
    },
    inactive = {
      a = { bg = bg_bar, fg = "#626a72" },
      b = { bg = bg_bar, fg = "#626a72" },
      c = { bg = bg_bar, fg = "#626a72" },
    },
  }
end

return {
  -- Inline color swatches (hex, rgb, hsl, Tailwind) like craftzdog's screenshot
  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      render = "background",
      enable_named_colors = true,
      enable_tailwind = true,
    },
  },

  -- Warm gold active tab pill + sleek dark slate inactive tabs (craftzdog style)
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        separator_style = "slant",
        always_show_bufferline = true,
        show_buffer_close_icons = false,
        show_close_icon = false,
      },
      highlights = {
        fill = { bg = "#10171e" },
        background = { bg = "#1e2730", fg = "#8b97a2" },
        buffer_selected = { bg = "#e0b868", fg = "#181616", bold = true, italic = false },
        buffer_visible = { bg = "#1e2730", fg = "#9e9b93" },
        separator = { fg = "#10171e", bg = "#1e2730" },
        separator_selected = { fg = "#10171e", bg = "#e0b868" },
        separator_visible = { fg = "#10171e", bg = "#1e2730" },
        modified = { bg = "#1e2730", fg = "#e0b868" },
        modified_selected = { bg = "#e0b868", fg = "#181616" },
        modified_visible = { bg = "#1e2730", fg = "#e0b868" },
        indicator_selected = { bg = "#e0b868", fg = "#e0b868" },
      },
    },
  },

  -- Floating pink filename badge at top-right of every split (craftzdog style)
  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local devicons = require "nvim-web-devicons"
      require("incline").setup {
        highlight = {
          groups = {
            InclineNormal = { guibg = "#e85d99", guifg = "#12181f" },
            InclineNormalNC = { guibg = "#26303a", guifg = "#9fb0bf" },
          },
        },
        window = { margin = { vertical = 0, horizontal = 1 } },
        hide = { cursorline = false },
        render = function(props)
          local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
          if filename == "" then
            filename = "[No Name]"
          end
          local ft_icon, ft_color = devicons.get_icon_color(filename)
          local modified = vim.bo[props.buf].modified and "[+] " or ""
          return {
            ft_icon and { " ", ft_icon, " ", guibg = props.focused and "#1c242c" or "#1e2730", guifg = ft_color } or "",
            { " " .. modified .. filename .. " ", gui = props.focused and "bold" or "none" },
          }
        end,
      }
    end,
  },

  -- Statusline matching craftzdog's blue NORMAL | branch | coral filename pill
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
        theme = craftzdog_lualine_theme(),
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
      })
      opts.sections = {
        lualine_a = { "mode" },
        lualine_b = { { "branch", icon = "" } },
        lualine_c = {
          {
            function()
              local dir = vim.fn.expand "%:.:h"
              if dir == "" or dir == "." then
                return ""
              end
              return dir .. "/"
            end,
            color = { fg = "#9fb0bf", bg = "#131b22" },
            padding = { left = 1, right = 0 },
          },
          {
            "filename",
            path = 0,
            color = { fg = "#12181f", bg = "#e06c75", gui = "bold" },
            padding = { left = 1, right = 1 },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            symbols = { error = " ", warn = " ", hint = " ", info = " " },
          },
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      }
      return opts
    end,
  },
}
