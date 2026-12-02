-- taplo: aktifkan validasi schema, Cargo.toml dipetakan eksplisit ke schema Cargo
vim.lsp.config('taplo', {
  settings = {
    evenBetterToml = {
      schema = {
        enabled = true,
        catalogs = { 'https://www.schemastore.org/api/json/catalog.json' },
        associations = {
          ['.*/Cargo\\.toml$'] = 'https://json.schemastore.org/cargo.json',
        },
      },
    },
  },
})
