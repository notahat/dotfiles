-- Find files, buffers, symbols and anything else through fzf.

-- Stands in for vim.ui.select until something first calls it, so fzf-lua can
-- stay lazy-loaded. The first call loads fzf-lua, which replaces
-- vim.ui.select with its own picker, then passes the call on to it. Built-in
-- pickers like z= and :tselect go through vim.ui.select, so they show in fzf.
local function select_with_fzf(...)
  require("fzf-lua").register_ui_select()
  return vim.ui.select(...)
end

return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = true,
  init = function()
    vim.ui.select = select_with_fzf
  end,
  opts = { "border-fused" },
}
