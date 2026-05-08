--[[ return {
    'Saghen/blink.cmp',
    enabled = true,
    version = '*',
    dependencies = {
	'mikavilpas/blink-ripgrep.nvim',
	{
	    'L3MON4D3/LuaSnip',
	    version = 'v2.*',
	    build = 'make install_jsregexp',
	    dependencies = {
		'rafamadriz/friendly-snippets',
		config = function()
		    require('luasnip.loaders.from_vscode').lazy_load()
		    require('luasnip.loaders.from_vscode').lazy_load({ paths = { vim.fn.stdpath 'config' .. '/snippets' } })

		    local extends = {
			typescript = { 'tsdoc' },
			javascript = { 'jsdoc' },
			lua = { 'luadoc' },
			python = { 'pydoc' },
			rust = { 'rustdoc' },
			cs = { 'csharpdoc' },
			java = { 'javadoc' },
			c = { 'cdoc' },
			cpp = { 'cppdoc' },
			php = { 'phpdoc' },
			kotlin = { 'kdoc' },
			ruby = { 'rdoc' },
			sh = { 'shelldoc' },
		    }
		    -- friendly-snippets - enable standardized comments snippets
		    for ft, snips in pairs(extends) do
			require('luasnip').filetype_extend(ft, snips)
		    end
		end,
	    },
	    opts = { history = true, delete_check_events = 'TextChanged' },
	},
    },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
	snippets = { preset = 'luasnip' },
	sources = {
	    default = {
		'lsp',
		'path',
		'buffer',
		'snippets',
		'ripgrep',
	    },
	    providers = {
		ripgrep = {
		    module = 'blink-ripgrep',
		    name = 'Ripgrep',
		    ---@module "blink-ripgrep"
		    ---@type blink-ripgrep.Options
		    opts = {
			prefix_min_len = 4,
			score_offset = 10, -- should be lower priority
			backend = {
			    ripgrep = {
				max_filesize = '300K',
				search_casing = '--smart-case',
			    }
			}
		    },
		},
	    }
	}
    }
} ]]

return {

    {
	"L3MON4D3/LuaSnip",
	lazy = true,
	dependencies = {
	    {
		"rafamadriz/friendly-snippets",
		config = function()
		    require("luasnip.loaders.from_vscode").lazy_load()
		    require("luasnip.loaders.from_vscode").lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })
		end,
	    },
	},
	opts = {
	    history = true,
	    delete_check_events = "TextChanged",
	},
    },
    {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" }, -- optional but recommended
	opts = {
	    completions = {
		lsp = {
		    enabled = true,
		},
	    },
	},
    },
    {
	'saghen/blink.cmp',
	-- optional: provides snippets for the snippet source
	dependencies = { 'rafamadriz/friendly-snippets' },

	-- use a release tag to download pre-built binaries
	version = '1.*',
	-- AND/OR build from source, requires nightly: https://rust-lang.github.io/rustup/concepts/channels.html#working-with-nightly-rust
	-- build = 'cargo build --release',
	-- If you use nix, you can build from source using latest nightly rust with:
	-- build = 'nix run .#build-plugin',

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
	    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
	    -- 'super-tab' for mappings similar to vscode (tab to accept)
	    -- 'enter' for enter to accept
	    -- 'none' for no mappings
	    --
	    -- All presets have the following mappings:
	    -- C-space: Open menu or open docs if already open
	    -- C-n/C-p or Up/Down: Select next/previous item
	    -- C-e: Hide menu
	    -- C-k: Toggle signature help (if signature.enabled = true)
	    --
	    -- See :h blink-cmp-config-keymap for defining your own keymap
	    keymap = { preset = 'default' },

	    appearance = {
		nerd_font_variant = 'mono'
	    },

	    completion = { documentation = { auto_show = false } },

	    -- Default list of enabled providers defined so that you can extend it
	    -- elsewhere in your config, without redefining it, due to `opts_extend`
	    -- See the fuzzy documentation for more information
	    fuzzy = { implementation = "prefer_rust_with_warning" }
	},
	opts_extend = { "sources.default" }
    },
}
