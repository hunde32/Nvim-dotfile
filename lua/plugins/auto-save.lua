return {
  "okuuva/auto-save.nvim",
  event = "VeryLazy",
  opts = {
    debounce_delay = 500, -- The delay in milliseconds
  },
  config = function(_, opts)
    require("auto-save").setup(opts)
    -- Add a custom autocmd to show the message
    vim.api.nvim_create_autocmd("User", {
      pattern = "AutoSave",
      callback = function()
        vim.notify("AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S"), "info")
      end,
    })
  end,
}
