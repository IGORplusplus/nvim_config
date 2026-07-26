return {
  "neovim/nvim-lspconfig",

  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "saghen/blink.cmp",
  },

  config = function()
	local orig_fs_root = vim.fs.root
	vim.fs.root = function(path, ...)
	    if type(path) ~= "string" or path == "" then
		return nil
	    end
	    return orig_fs_root(path, ...)
	end
    require("mason").setup()

    local lspconfig = require("lspconfig")
    local mason_lspconfig = require("mason-lspconfig")
    local blink_cmp = require("blink.cmp")

    local capabilities = blink_cmp.get_lsp_capabilities()

    local on_attach = function(_, bufnr)
	    vim.notify("LSP attached to " .. bufnr)  -- ADD THIS
      local opts = { buffer = bufnr }

      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    end

    local servers = {
      clangd = {},

	    lua_ls = {
		settings = {
		    Lua = {
			runtime = {
			    version = "LuaJIT",
			},
			diagnostics = {
			    globals = { "vim" },
			},
			workspace = {
			    maxPreload = 1000,
			    preloadFileSize = 50000,
			    library = { vim.env.VIMRUNTIME },
			    checkThirdParty = false,
			},
			telemetry = {
			    enable = false,
			},
		    },
		},
	    },

      pyright = {},

      ocamllsp = {
        cmd = { "ocamllsp" },

	root_dir = function(fname)
	    fname = fname or vim.api.nvim_buf_get_name(0)
	    if type(fname) ~= "string" or fname == "" or fname:match("^oil://") then
		return nil
	    end
	    if vim.fn.isdirectory(fname) == 1 then
		return nil
	    end
	    return vim.fs.root(fname, {
		"dune-project",
		"dune-workspace",
		".git",
	    })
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

      typst_lsp = {
        cmd = { "typst-lsp" },
        filetypes = { "typst" },
      },

      svelte = {
        cmd = { "svelteserver", "--stdio" },
        filetypes = { "svelte" },
      },
    }

    mason_lspconfig.setup({
      ensure_installed = vim.tbl_keys(servers),
      automatic_installation = true,
    })

	for server_name, config in pairs(servers) do
	    local opts = vim.tbl_deep_extend("force", {
		on_attach = on_attach,
		capabilities = capabilities,
		root_dir = function(fname)
		    if type(fname) ~= "string" or fname == "" or fname:match("^oil://") then
			return nil
		    end
		    return require("lspconfig.util").root_pattern(".git")(fname)
		end,
	    }, config)
	    lspconfig[server_name].setup(opts)
	end

    vim.diagnostic.config({
      virtual_text = {
        prefix = "●",
      },

      float = {
        border = "rounded",
      },

      update_in_insert = false,
    })
  end,
}
