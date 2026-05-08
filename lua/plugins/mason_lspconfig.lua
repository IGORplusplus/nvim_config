return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp", -- completion plugin
  },
  config = function()
    local mason_lspconfig = require("mason-lspconfig")
    local blink_cmp = require("blink.cmp")

    -- Capabilities from blink
    local capabilities = blink_cmp.get_lsp_capabilities()

    -- on_attach for keymaps
    local on_attach = function(_, bufnr)
      local opts = { buffer = bufnr }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end

    -- LSP server list + custom settings
    local servers = {
      clangd = {},
      lua_ls = {
        settings = {
          Lua = {
            workspace = { maxPreload = 1000, preloadFileSize = 50000, library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
            telemetry = { enable = false },
          },
        },
      },
      pyright = {},
	    ["ocaml-lsp-server"] = {
		cmd = { "ocamllsp" },
		root_dir = function(fname)
		    fname = fname or vim.api.nvim_buf_get_name(0)
		    if fname == "" or vim.fn.isdirectory(fname) == 1 then
			return nil
		    end
		    return vim.fs.root(fname, { "dune-project", "dune-workspace", ".git" })
		end,
	    },
      rust_analyzer = {},
      gopls = {},
      html = {},
      cssls = {},
      bashls = {},
      jsonls = {},
      yamlls = {},
      zls = {},
      tinymist = {},
	    typst_lsp = { cmd = { "typst-lsp" }, filetypes = { "typst" } },
	    svelteserver = { cmd = { "svelteserver", "--stdio" }, filetypes = { "svelte" } },
    }

    -- Ensure Mason installs all servers
    mason_lspconfig.setup({ ensure_installed = vim.tbl_keys(servers), automatic_installation = true })

    -- Setup each LSP server directly (no setup_handlers)
    for server_name, config in pairs(servers) do
      local opts = vim.tbl_deep_extend("force", { on_attach = on_attach, capabilities = capabilities }, config)
      vim.lsp.config[server_name].setup(opts)
    end

    -- Optional diagnostics styling
    vim.diagnostic.config({
      virtual_text = { prefix = "●" },
      float = { border = "rounded" },
      update_in_insert = false,
    })
  end,
}
