-- Completion & info crate di Cargo.toml (data dari crates.io)
-- https://github.com/saecki/crates.nvim

vim.pack.add {
  { src = 'https://github.com/saecki/crates.nvim', version = vim.version.range '*' },
}

require('crates').setup {
  completion = {
    crates = { enabled = true, max_results = 8, min_chars = 3 },
  },
  -- Mode LSP internal: completion/hover/actions masuk lewat LSP,
  -- jadi langsung muncul di blink.cmp tanpa konfigurasi source tambahan.
  lsp = {
    enabled = true,
    actions = true,
    completion = true,
    hover = true,
  },
}
