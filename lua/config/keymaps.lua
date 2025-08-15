-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps her

-- Exit Insert mode (normal file editing)
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, desc = "Exit insert mode with jk" })

-- Exit Terminal typing mode
vim.keymap.set("t", "jk", [[<C-\><C-n>]], { noremap = true, desc = "Exit terminal mode with jk" })

-- Toggle between terminal and previous window
local last_win = nil

vim.keymap.set("n", "<leader>tt", function()
  local cur_win = vim.api.nvim_get_current_win()
  local term_win = nil

  -- Check for an existing terminal window
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].buftype == "terminal" then
      term_win = win
      break
    end
  end

  if term_win then
    if cur_win == term_win and last_win and vim.api.nvim_win_is_valid(last_win) then
      -- If already in terminal, go back to previous window
      vim.api.nvim_set_current_win(last_win)
    else
      -- Remember current window and go to terminal
      last_win = cur_win
      vim.api.nvim_set_current_win(term_win)
    end
  else
    -- No terminal open, create one below
    last_win = cur_win
    vim.cmd("belowright split | terminal")
  end
end, { desc = "Toggle focus to terminal and back" })

-- Minimize terminal window height to 1 line
vim.keymap.set("n", "<leader>tm", function()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].buftype == "terminal" then
      vim.api.nvim_set_current_win(win)
      vim.cmd("resize 1")
      return
    end
  end
end, { desc = "Minimize terminal height" })
