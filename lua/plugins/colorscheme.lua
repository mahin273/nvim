return {
  -- Official Kanagawa (Wave = vivid colorful syntax, matching craftzdog's screenshot)
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      compile = false,
      undercurl = true,
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
      statementStyle = { bold = true },
      transparent = true,
      theme = "wave",
      background = {
        dark = "wave",
        light = "lotus",
      },
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides = function()
        return {
          -- Frosted transparent UI (shows Ghostty/Hyprland blurred background everywhere)
          Normal = { bg = "none" },
          NormalNC = { bg = "none" },
          NormalSB = { bg = "none" },
          NormalFloat = { bg = "none" },
          SignColumn = { bg = "none" },
          FoldColumn = { bg = "none" },
          EndOfBuffer = { bg = "none" },
          SnacksPicker = { bg = "none" },
          SnacksPickerList = { bg = "none" },
          SnacksPickerInput = { bg = "none" },
          SnacksPickerPreview = { bg = "none" },
          SnacksPickerTitle = { fg = "#e0b868", bg = "none", bold = true },
          SnacksPickerBorder = { fg = "#4b5a68", bg = "none" },
          FloatBorder = { fg = "#4b5a68", bg = "none" },
          FloatTitle = { fg = "#e0b868", bg = "none", bold = true },
          WinSeparator = { fg = "#2a353f", bg = "none" },
          CursorLine = { bg = "#18232d" },
          CursorLineNr = { fg = "#e0b868", bold = true },
          LineNr = { fg = "#54616d" },

          -- Vivid Kanagawa syntax matching craftzdog's screenshot
          Comment = { fg = "#727169", italic = true },
          ["@comment"] = { fg = "#727169", italic = true },
          String = { fg = "#98bb6c" },
          ["@string"] = { fg = "#98bb6c" },
          Function = { fg = "#7fb4ca" },
          ["@function"] = { fg = "#7fb4ca" },
          ["@function.call"] = { fg = "#7e9cd8" },
          ["@function.method"] = { fg = "#7fb4ca" },
          ["@function.method.call"] = { fg = "#7e9cd8" },
          Keyword = { fg = "#957fb8", italic = true },
          ["@keyword"] = { fg = "#957fb8", italic = true },
          ["@keyword.function"] = { fg = "#957fb8", italic = true },
          ["@keyword.import"] = { fg = "#e46876" },
          ["@keyword.export"] = { fg = "#e46876" },
          ["@keyword.return"] = { fg = "#ff5d62", italic = true },
          ["@keyword.conditional"] = { fg = "#e46876", italic = true },
          ["@keyword.repeat"] = { fg = "#e46876", italic = true },
          Type = { fg = "#7aa89f" },
          ["@type"] = { fg = "#7aa89f" },
          ["@type.builtin"] = { fg = "#7aa89f", italic = true },
          Number = { fg = "#d27e99" },
          ["@number"] = { fg = "#d27e99" },
          Boolean = { fg = "#ffa066", bold = true },
          ["@boolean"] = { fg = "#ffa066", bold = true },
          Constant = { fg = "#ffa066" },
          ["@constant"] = { fg = "#ffa066" },
          ["@property"] = { fg = "#e6c384" },
          ["@variable.member"] = { fg = "#e6c384" },
          ["@variable.parameter"] = { fg = "#b8b4d0" },
          ["@variable"] = { fg = "#dcd7ba" },
          ["@operator"] = { fg = "#c0a36e" },
          ["@punctuation.bracket"] = { fg = "#9cabca" },
          ["@punctuation.delimiter"] = { fg = "#9cabca" },
          ["@tag"] = { fg = "#e6c384" },
          ["@tag.attribute"] = { fg = "#7fb4ca", italic = true },
          ["@tag.delimiter"] = { fg = "#9cabca" },

          -- Dashboard colors
          SnacksDashboardHeader = { fg = "#7eb6e6" },
          SnacksDashboardIcon = { fg = "#98bb6c" },
          SnacksDashboardDesc = { fg = "#dcd7ba" },
          SnacksDashboardKey = { fg = "#e0b868", bold = true },
          SnacksDashboardFooter = { fg = "#957fb8", italic = true },
        }
      end,
    },
  },
  -- Extra themes for live preview (Space u C)
  { "Mofiqul/dracula.nvim" },
  {
    "loctvl842/monokai-pro.nvim",
    opts = { filter = "spectrum" },
  },
  {
    "scottmckendry/cyberdream.nvim",
    opts = { variant = "default", saturation = 1 },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "kanagawa-wave",
    },
  },
}
