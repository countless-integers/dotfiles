local bufnr = vim.api.nvim_get_current_buf()
vim.keymap.set(
  "n",
  "<leader>a",
  function()
    vim.cmd.RustLsp('codeAction') -- supports rust-analyzer's grouping
    -- or vim.lsp.buf.codeAction() if you don't want grouping.
  end,
  { silent = true, buffer = bufnr }
)
vim.keymap.set(
  "n",
  "K",  -- Override Neovim's built-in hover keymap with rustaceanvim's hover actions
  function()
    vim.cmd.RustLsp({'hover', 'actions'})
  end,
  { silent = true, buffer = bufnr }
)
vim.keymap.set(
  "n",
  "<leader>tt",
  function()
    vim.cmd.RustLsp('run') -- runs the test/binary under the cursor
  end,
  { silent = true, buffer = bufnr, desc = "Run target under cursor" }
)
vim.keymap.set(
  "n",
  "<leader>tl",
  function()
    vim.cmd.RustLsp({'run', bang = true}) -- reruns the last runnable
  end,
  { silent = true, buffer = bufnr, desc = "Rerun last target" }
)
