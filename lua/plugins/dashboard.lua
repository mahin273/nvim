return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.dashboard = opts.dashboard or {}
      opts.dashboard.preset = opts.dashboard.preset or {}
      opts.dashboard.preset.header = [[
██╗  ██╗ ██████╗ ██╗  ██╗
██║  ██║██╔═████╗██║  ██║
███████║██║██╔██║███████║
╚════██║████╔╝██║╚════██║
     ██║╚██████╔╝     ██║
     ╚═╝ ╚═════╝      ╚═╝
]]
      local keys = opts.dashboard.preset.keys or {
        { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
        { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
        { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
        { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
        { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
        { icon = " ", key = "s", desc = "Restore Session", section = "session" },
        { icon = " ", key = "x", desc = "Lazy Extras", action = ":LazyExtras" },
        { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
      }
      -- Insert Keymaps option (avoid duplicating if merged multiple times)
      local has_k = false
      for _, item in ipairs(keys) do
        if item.key == "k" then
          has_k = true
          break
        end
      end
      if not has_k then
        local idx = #keys
        for i, item in ipairs(keys) do
          if item.key == "c" then
            idx = i
            break
          end
        end
        table.insert(keys, idx, {
          icon = " ",
          key = "k",
          desc = "Keymaps",
          action = ":lua Snacks.picker.keymaps()",
        })
      end
      opts.dashboard.preset.keys = keys
      return opts
    end,
  },
}
