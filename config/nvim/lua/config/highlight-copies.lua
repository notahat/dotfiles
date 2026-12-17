-- Flash the text you've just yanked or put, so you can see what was copied
-- or where the paste landed.

-- Highlights the region of the yank or put that triggered the event, for
-- vim.hl.hl_op's default of 150 ms.
local function highlight_copied_or_pasted_text()
  vim.hl.hl_op()
end

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
  callback = highlight_copied_or_pasted_text,
})
