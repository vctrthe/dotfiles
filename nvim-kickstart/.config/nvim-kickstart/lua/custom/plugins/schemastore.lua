-- Schema untuk yamlls dan jsonls
-- https://github.com/b0o/SchemaStore.nvim
vim.pack.add { 'https://github.com/b0o/SchemaStore.nvim' }

local schemastore = require 'schemastore'

vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = schemastore.json.schemas(),
      validate = { enable = true },
    },
  },
})

vim.lsp.config('yamlls', {
  settings = {
    yaml = {
      -- Matikan katalog bawaan yamlls, diganti SchemaStore.nvim (lebih lengkap & offline)
      schemaStore = { enable = false, url = '' },
      schemas = vim.tbl_extend('force', schemastore.yaml.schemas(), {
        -- Schema Kubernetes bawaan yamlls, berlaku untuk file di lokasi ini
	kubernetes = {
          'k8s/**/*.yaml', 'k8s/**/*.yml',
	  'manifests/**/*.yaml', 'manifests/**/*.yml',
	  '*.k8s.yaml', '*.k8s.yml',
	},
      }),
      validate = true,
      completion = true,
      hover = true,
      format = { enable = false },
    },
  },
})
