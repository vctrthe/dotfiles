-- rust-analyzer dari rustup (bukan Mason): versi selalu sesuai toolchain aktif.
vim.lsp.config('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      check = { command = 'clippy' },
      cargo = { allFeatures = true },
      procMacro = { enable = true },
    },
  },
})
vim.lsp.enable('rust_analyzer')
