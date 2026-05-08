--[[ -- Mason and LSP setup
local mason_lspconfig = require("mason-lspconfig")
local blink_cmp = require("blink.cmp")

-- Capabilities from blink.cmp
local capabilities = blink_cmp.get_lsp_capabilities()

-- Define your LSP servers and their configurations
local servers = {
  clangd = {},
  lua_ls = {
    settings = {
      Lua = {
        workspace = {
          maxPreload = 1000,
          preloadFileSize = 50000,
          library = {
            vim.env.VIMRUNTIME,
          },
          checkThirdParty = false,
        },
        telemetry = { enable = false },
      },
    },
  },
  pyright = {},
  rust_analyzer = {},
  gopls = {},
  html = {},
  cssls = {},
  bashls = {},
  jsonls = {},
  yamlls = {},
  zls = {},
  tinymist = {},
}

-- Initialize Mason
require("mason").setup()
mason_lspconfig.setup({
  ensure_installed = vim.tbl_keys(servers),
})

-- Setup each server with the new API (vim.lsp.config)
mason_lspconfig.setup_handlers({
  function(server_name)
    local opts = servers[server_name] or {}
    opts.capabilities = capabilities
    vim.lsp.config[server_name].setup(opts)
  end,
}) ]]
