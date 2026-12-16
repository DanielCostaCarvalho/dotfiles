vim.opt.guifont = "Jetbrains Mono:h12"
vim.opt.hidden = true
vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.wo.relativenumber = true
vim.opt.mouse = "a"
vim.opt.inccommand = "split"
vim.opt.colorcolumn = "80,120"

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.copyindent = true
vim.opt.scrolloff = 4

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true
vim.opt.spell = true
vim.opt.spelllang = "en,pt_br"

vim.o.foldcolumn = '1' -- '0' is not bad
vim.o.foldlevel = 99   -- Using ufo provider need a large value, feel free to decrease the value
vim.o.foldlevelstart = 99
vim.o.foldenable = true

vim.opt.clipboard = "unnamedplus"

vim.opt.completeopt = "menuone,noinsert,noselect"

vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  "nvim-lua/plenary.nvim",
  { "DrKJeff16/project.nvim",    config = true }, -- manage projects
  "LunarVim/bigfile.nvim",
  -- Telescope
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- Visual
  {
    "stevearc/dressing.nvim",
    opts = {
      input = {
        relative = "editor",
      },
    },
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      -- add any options here
    },
    dependencies = {
      -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
      "MunifTanjim/nui.nvim",
      -- OPTIONAL:
      --   `nvim-notify` is only needed, if you want to use the notification view.
      --   If not available, we use `mini` as the fallback
      -- "rcarriga/nvim-notify",
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    branch = "main",
    lazy = false,
    opts = {
      ensure_installed = {
        "html",
        "javascript",
        "tsx",
        "typescript",
        "elixir",
        "go",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "php",
        "phpdoc",
        "regex",
        "blade",
        "vimdoc",
        "yaml",
        "sql",
      },
      highlight = { enable = true },
    },
  },
  {
    "RRethy/base16-nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local ok, matugen = pcall(require, 'matugen')
      if ok then matugen.setup() end
    end,
  },
  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000,
  -- },
  -- {
  --   "folke/tokyonight.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {},
  -- },
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      sections = {
        lualine_x = { "searchcount", "harpoon2", "encoding", "fileformat", "filetype" },
      },
    },
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
  },
  {
    "letieu/harpoon-lualine",
    dependencies = {
      {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
      },
    },
  },

  -- Notes
  {
    "zk-org/zk-nvim",
    config = function()
      require("zk").setup({
        picker = "telescope",
      })
    end,
  },

  -- File Navigation
  {
    "mohseenrm/marko.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      debug = false -- Set to true for verbose logging
    }
  },
  {
    "fnune/recall.nvim",
    version = "*",
    opts = {},
  },
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = "nvim-lua/plenary.nvim",
    opts = {
      settings = {
        save_on_toggle = true,
        sync_on_ui_close = true,
      },
      terms = {
        settings = {
          save_on_toggle = false,
          select_with_nil = false,
          sync_on_ui_close = false,
        },
      },
    },
  },
  {
    "Peeeaje/zellij-nav.nvim",
    lazy = true,
    event = "VeryLazy",
    keys = {
      { "<c-h>", "<cmd>ZellijNavigateLeft<cr>",  { silent = true, desc = "navigate left" } },
      { "<c-j>", "<cmd>ZellijNavigateDown<cr>",  { silent = true, desc = "navigate down" } },
      { "<c-k>", "<cmd>ZellijNavigateUp<cr>",    { silent = true, desc = "navigate up" } },
      { "<c-l>", "<cmd>ZellijNavigateRight<cr>", { silent = true, desc = "navigate right" } },
    },
    opts = {},
  },
  {
    'kevinhwang91/nvim-ufo',
    dependencies = { 'kevinhwang91/promise-async' },
    -- opts = {
    --   provider_selector = function(bufnr, filetype, buftype)
    --     return { 'treesitter', 'indent' }
    --   end
    -- },
    config = function()
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.foldingRange = {
        dynamicRegistration = false,
        lineFoldingOnly = true
      }
      local language_servers = vim.lsp.get_clients() -- or list servers manually like {'gopls', 'clangd'}
      for _, ls in ipairs(language_servers) do
        require('lspconfig')[ls].setup({
          capabilities = capabilities
        })
      end
      require('ufo').setup()
    end
  },
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      update_focused_file = {
        enable = true,
        update_root = true,
      },
      view = {
        side = "right",
      },
      diagnostics = {
        enable = true,
        show_on_dirs = false,
        show_on_open_dirs = true,
        debounce_delay = 50,
        severity = {
          min = vim.diagnostic.severity.HINT,
          max = vim.diagnostic.severity.ERROR,
        },
        icons = {
          hint = "",
          info = "",
          warning = "",
          error = "",
        },
      },
    },
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
        desc = "Remote Flash",
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
        desc = "Treesitter Search",
      },
      {
        "<c-s>",
        mode = { "c" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash Search",
      },
    },
  },

  -- Git
  {
    "NeogitOrg/neogit",
    dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim" },
    config = true,
    branch = "master",
  },
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
        delay = 4000,
        ignore_whitespace = false,
      },
    },
  },

  --HTTP requests
  {
    "rest-nvim/rest.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("rest-nvim").setup({
        jump_to_request = true,
      })
    end,
    version = "1.1",
  },

  -- lsp
  "williamboman/mason.nvim",
  "williamboman/mason-lspconfig.nvim",
  {
    "neovim/nvim-lspconfig",
    -- config = function()
    -- 	local lspconfig = require("lspconfig")
    -- 	local configs = require("lspconfig.configs")
    --
    -- 	-- Configure it
    -- 	configs.blade = {
    -- 		default_config = {
    -- 			-- Path to the executable: laravel-dev-generators
    -- 			cmd = { "laravel-dev-tools", "lsp" },
    -- 			filetypes = { "blade", "php" },
    -- 			root_dir = function(fname)
    -- 				return lspconfig.util.find_git_ancestor(fname)
    -- 			end,
    -- 			settings = {},
    -- 		},
    -- 	}
    -- 	-- Set it up
    -- 	lspconfig.blade.setup({
    -- 		-- Capabilities is specific to my setup.
    -- 		capabilities = capabilities,
    -- 	})
    -- end,
  },
  { "VonHeikemen/lsp-zero.nvim", branch = "v3.x" },
  -- {
  -- 	"stevearc/conform.nvim",
  -- 	opts = {
  -- 		formatters_by_ft = {
  -- 			lua = { "stylua" },
  -- 			php = {
  -- 				pint = {
  -- 					tmpfile_format = "/tmp/.conform.$RANDOM.$FILENAME",
  -- 				},
  -- 				"php_cs_fixer",
  -- 				stop_after_first = true,
  -- 			},
  -- 			javascript = { "biome" },
  -- 			typescript = { "biome" },
  -- 			typescriptreact = { "biome" },
  -- 		},
  -- 		format_on_save = {
  -- 			-- These options will be passed to conform.format()
  -- 			timeout_ms = 10000,
  -- 			lsp_format = "fallback",
  -- 		},
  -- 	},
  -- },
  {
    "nvimtools/none-ls.nvim",
    config = function()
      local async_formatting = function(bufnr)
        bufnr = bufnr or vim.api.nvim_get_current_buf()

        vim.lsp.buf_request(
          bufnr,
          "textDocument/formatting",
          vim.lsp.util.make_formatting_params({}),
          function(err, res, ctx)
            if err then
              local err_msg = type(err) == "string" and err or err.message
              -- you can modify the log message / level (or ignore it completely)
              vim.notify("formatting: " .. err_msg, vim.log.levels.WARN)
              return
            end

            -- don't apply results if buffer is unloaded or has been modified
            if not vim.api.nvim_buf_is_loaded(bufnr) or vim.api.nvim_buf_get_option(bufnr, "modified") then
              return
            end

            if res then
              local client = vim.lsp.get_client_by_id(ctx.client_id)
              vim.lsp.util.apply_text_edits(res, bufnr, client and client.offset_encoding or "utf-16")
              vim.api.nvim_buf_call(bufnr, function()
                vim.cmd("silent noautocmd update")
              end)
            end
          end
        )
      end
      local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
      local null_ls = require("null-ls")

      null_ls.setup({
        sources = {
          null_ls.builtins.formatting.biome,
          null_ls.builtins.formatting.stylua,
          null_ls.builtins.formatting.pint.with({
            temp_dir = "/tmp",
            timeout = 10000,
          }),
          null_ls.builtins.diagnostics.credo,
          null_ls.builtins.formatting.mix,
          null_ls.builtins.formatting.gofmt,
        },
        on_attach = function(client, bufnr)
          if client:supports_method("textDocument/formatting") then
            vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
            vim.api.nvim_create_autocmd("BufWritePost", {
              group = augroup,
              buffer = bufnr,
              callback = function()
                async_formatting(bufnr)
              end,
            })
          end
        end,
      })
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
  },
  --
  -- autocomplete
  {
    'saghen/blink.cmp',
    dependencies = { 'rafamadriz/friendly-snippets' },
    version = '1.*',
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500,
        },
        list = {
          selection = {
            preselect = false,
            auto_insert = false,
          },
        },
        menu = {
          draw = {
            columns = {
              { "label",     "label_description", gap = 1 },
              { "kind_icon", "kind" }
            },
          },

        }
      },
      keymap = {
        preset = "default",
        ["<Enter>"] = { "accept", "fallback" },
      },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer', 'minuet' },
        providers = {
          minuet = {
            name = 'minuet',
            module = 'minuet.blink',
            async = true,
            -- Should match minuet.config.request_timeout * 1000,
            -- since minuet.config.request_timeout is in seconds
            timeout_ms = 3000,
            score_offset = 50, -- Gives minuet higher priority among suggestions
          },
        },
      },
    },
    opts_extend = { "sources.default" }
  },
  { "windwp/nvim-autopairs", config = true },
  {
    'milanglacier/minuet-ai.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('minuet').setup {
        virtualtext = {
          auto_trigger_ft = { '*' },
          keymap = {
            -- accept whole completion
            accept = '<A-a>',
            -- accept one line
            accept_line = '<Right>',
            -- accept n lines (prompts for number)
            -- e.g. "A-z 2 CR" will accept 2 lines
            accept_n_lines = '<A-z>',
            -- Cycle to prev completion item, or manually invoke completion
            prev = '<A-[>',
            -- Cycle to next completion item, or manually invoke completion
            next = '<A-]>',
            dismiss = '<A-e>',
          },
        },
        debounce = 0,
        blink = {
          enable_auto_complete = true,
        },
        provider = 'openai_fim_compatible',
        n_completions = 1,
        after_cursor_filter_length = 20,
        before_cursor_filter_length = 5,
        context_window = 512,
        provider_options = {
          openai_fim_compatible = {
            -- For Windows users, TERM may not be present in environment variables.
            -- Consider using APPDATA instead.
            api_key = 'TERM',
            name = 'Llama.cpp',
            end_point = 'http://localhost:8080/v1/completions',
            -- The model is set by the llama-cpp server and cannot be altered
            -- post-launch.
            model = 'Qwen/Qwen2.5-Coder-3B-Instruct-GGUF:Q8_0',
            optional = {
              max_tokens = 56,
              top_p = 0.9,
            },
            -- Llama.cpp does not support the `suffix` option in FIM completion.
            -- Therefore, we must disable it and manually populate the special
            -- tokens required for FIM completion.
            template = {
              prompt = function(context_before_cursor, context_after_cursor, _)
                return '<|fim_prefix|>'
                    .. context_before_cursor
                    .. '<|fim_suffix|>'
                    .. context_after_cursor
                    .. '<|fim_middle|>'
              end,
              suffix = false,
            },
          },
          -- openai_fim_compatible = {
          --   -- For Windows users, TERM may not be present in environment variables.
          --   -- Consider using APPDATA instead.
          --   api_key = function() return 'sk-xxxx' end,
          --   name = 'Ollama',
          --   end_point = 'http://localhost:11434/v1/completions',
          --   model = "qwen2.5-coder:1.5b",
          --   optional = {
          --     max_tokens = 56,
          --     top_p = 0.9,
          --   },
          -- },
        },
      }
    end,
  },

  -- snippets
  "L3MON4D3/LuaSnip",

  -- key bindings
  { "folke/which-key.nvim",  config = true },

  -- Debugger
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap, dapui = require("dap"), require("dapui")

      dapui.setup({
        controls = {
          element = "repl",
          enabled = true,
          icons = {
            disconnect = "",
            pause = "",
            play = "",
            run_last = "",
            step_back = "",
            step_into = "",
            step_out = "",
            step_over = "",
            terminate = "",
          },
        },
        element_mappings = {},
        expand_lines = true,
        floating = {
          border = "single",
          mappings = {
            close = { "q", "<Esc>" },
          },
        },
        force_buffers = true,
        icons = {
          collapsed = "",
          current_frame = "",
          expanded = "",
        },
        layouts = {
          {
            elements = {
              {
                id = "scopes",
                size = 0.2,
              },
              {
                id = "breakpoints",
                size = 0.2,
              },
              {
                id = "stacks",
                size = 0.2,
              },
              {
                id = "watches",
                size = 0.2,
              },
              {
                id = "repl",
                size = 0.2,
              },
            },
            position = "right",
            size = 40,
          },
        },
        mappings = {
          edit = "e",
          expand = { "<CR>", "<2-LeftMouse>" },
          open = "o",
          remove = "d",
          repl = "r",
          toggle = "t",
        },
        render = {
          indent = 1,
          max_value_lines = 100,
        },
      })

      dap.adapters.php = {
        type = "executable",
        command = vim.fn.expand(vim.fn.resolve(vim.fn.stdpath("data") .. "/mason/bin/php-debug-adapter")),
      }

      dap.configurations.php = {
        {
          type = "php",
          request = "launch",
          name = "Listen for Xdebug",
          port = 9003,
        },
      }

      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end
    end,
  },
})

-- vim.cmd.colorscheme("catppuccin-latte")

vim.keymap.set("x", "<leader>x", [["_d]])
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

local harpoon = require("harpoon")

---@type HarpoonList
local term_list = harpoon:list("terms")

---@return string name of the created terminal
local function create_terminal()
  vim.cmd("terminal")
  local buf_id = vim.api.nvim_get_current_buf()
  return vim.api.nvim_buf_get_name(buf_id)
end

---@param index number: The index of the terminal to select.
local function select_term(index)
  if index > term_list:length() then
    create_terminal()
    print("Creating terminal", index)
    -- just append the newly open terminal
    term_list:add()
  else
    -- find in list
    print("selecting terminal", index)
    term_list:select(index)
  end
end

-- Autocommand to remove closed terminal from the list
vim.api.nvim_create_autocmd("TermClose", {
  pattern = "*",
  callback = function(_)
    for _, term in ipairs(term_list.items) do
      local bufnr = vim.fn.bufnr(term.value)
      if bufnr == -1 then
        print("Removing:" .. term.value)
        term_list:remove(term)
      end
    end
  end,
})

local wk = require("which-key")

wk.add({
  { "<leader><leader>", "<cmd>Telescope find_files<cr>", desc = "Find File" },
  { "<leader>P",        "<cmd>Lazy<cr>",                 desc = "Plugins" },
  { "<leader>b",        group = "buffer" },
  { "<leader>bL",       "<cmd>Telescope buffers<cr>",    desc = "[L]ist all" },
  { "<leader>ba",       "<cmd>Telescope buffers<cr>",    desc = "List [A]ll" },
  { "<leader>bc",       group = "close" },
  { "<leader>bcc",      "<cmd>bdelete<cr>",              desc = "Close [C]urrent" },
  { "<leader>bk",       "<cmd>bdelete<cr>",              desc = "[K]ill" },
  { "<leader>d",        group = "debugger" },
  { "<leader>db",       "<cmd>DapToggleBreakpoint<cr>",  desc = "toggle [B]reakpointg" },
  { "<leader>dc",       "<cmd>DapContinue<cr>",          desc = "[C]ontinue debug" },
  { "<leader>di",       "<cmd>DapNew<cr>",               desc = "[I]nit debug" },
  { "<leader>dj",       "<cmd>DapStepInto<cr>",          desc = "Step Into" },
  { "<leader>dk",       "<cmd>DapStepOut<cr>",           desc = "Step Out" },
  { "<leader>dl",       "<cmd>DapStepOver<cr>",          desc = "Step Over" },
  { "<leader>dt",       "<cmd>DapTerminate<cr>",         desc = "[T]erminate debug" },
  { "<leader>du",       group = "ui" },
  {
    "<leader>duc",
    function()
      require("dapui").close()
    end,
    desc = "[C]lose debug ui"
  },
  {
    "<leader>duo",
    function()
      require("dapui").open()
    end,
    desc = "[O]pen debug ui"
  },
  { "<leader>f",  group = "file" },
  { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "[F]ind File" },
  { "<leader>fn", "<cmd>enew<cr>",                 desc = "[N]ew File" },
  { "<leader>fr", "<cmd>Telescope oldfiles<cr>",   desc = "Open [R]ecent File" },
  { "<leader>g",  group = "git" },
  { "<leader>gg", "<cmd>Neogit<cr>",               desc = "Open neogit" },
  { "<leader>h",  group = "Harpoon" },
  {
    "<leader>ha",
    function()
      harpoon:list():add()
    end,
    desc = "[A]dd file"
  },
  {
    "<leader>hh",
    function()
      harpoon:list():prev({ ui_nav_wrap = true })
    end,
    desc = "Navigate to prev"
  },
  {
    "<leader>hl",
    function()
      harpoon:list():next({ ui_nav_wrap = true })
    end,
    desc = "Navigate to next"
  },
  {
    "<leader>hm",
    function()
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end,
    desc = "Toggle [M]enu"
  },
  { "<leader>hn", group = "Navigate" },
  {
    "<leader>hne",
    function()
      harpoon:list():select(3)
    end,
    desc = "Navigate to 3"
  },
  {
    "<leader>hni",
    function()
      harpoon:list():select(8)
    end,
    desc = "Navigate to 8"
  },
  {
    "<leader>hno",
    function()
      harpoon:list():select(9)
    end,
    desc = "Navigate to 9"
  },
  {
    "<leader>hnp",
    function()
      harpoon:list():select(10)
    end,
    desc = "Navigate to 10"
  },
  {
    "<leader>hnq",
    function()
      harpoon:list():select(1)
    end,
    desc = "Navigate to 1"
  },
  {
    "<leader>hnr",
    function()
      harpoon:list():select(4)
    end,
    desc = "Navigate to 4"
  },
  {
    "<leader>hnt",
    function()
      harpoon:list():select(5)
    end,
    desc = "Navigate to 5"
  },
  {
    "<leader>hnu",
    function()
      harpoon:list():select(7)
    end,
    desc = "Navigate to 7"
  },
  {
    "<leader>hnw",
    function()
      harpoon:list():select(2)
    end,
    desc = "Navigate to 2"
  },
  {
    "<leader>hny",
    function()
      harpoon:list():select(6)
    end,
    desc = "Navigate to 6"
  },
  { "<leader>hs", "<cmd>Telescope harpoon marks<cr>", desc = "[S]how marks" },
  { "<leader>ht", group = "Terminal" },
  {
    "<leader>hte",
    function()
      select_term(3)
    end,
    desc = "Open Terminal 3"
  },
  {
    "<leader>hti",
    function()
      select_term(8)
    end,
    desc = "Open Terminal 8"
  },
  {
    "<leader>htm",
    function()
      harpoon.ui:toggle_quick_menu(harpoon:list("terms"))
    end,
    desc = "Toggle [M]enu"
  },
  {
    "<leader>hto",
    function()
      select_term(9)
    end,
    desc = "Open Terminal 9"
  },
  {
    "<leader>htp",
    function()
      select_term(10)
    end,
    desc = "Open Terminal 10"
  },
  {
    "<leader>htq",
    function()
      select_term(1)
    end,
    desc = "Open Terminal 1"
  },
  {
    "<leader>htr",
    function()
      select_term(4)
    end,
    desc = "Open Terminal 4"
  },
  {
    "<leader>htt",
    function()
      select_term(5)
    end,
    desc = "Open Terminal 5"
  },
  {
    "<leader>htu",
    function()
      select_term(7)
    end,
    desc = "Open Terminal 7"
  },
  {
    "<leader>htw",
    function()
      select_term(2)
    end,
    desc = "Open Terminal 2"
  },
  {
    "<leader>hty",
    function()
      select_term(6)
    end,
    desc = "Open Terminal 6"
  },
  { "<leader>l",  group = "LSP" },
  { "<leader>la", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "Code [A]ctions" },
  { "<leader>lc", "<cmd>lua vim.lsp.buf.rename()<cr>",      desc = "[C]hange name" },
  { "<leader>ld", "<cmd>Telescope diagnostics<cr>",         desc = "Show [D]iagnostics" },
  {
    "<leader>le",
    function()
      vim.diagnostic.open_float()
    end,
    desc = "Show [E]rror"
  },
  {
    "<leader>lf",
    function()
      vim.lsp.buf.format({
        bufnr = bufnr,
        filter = function(client)
          return client.name == "null-ls"
        end,
      })
    end,
    desc = "[F]ormat code"
  },
  {
    "<leader>lh",
    function()
      vim.lsp.buf.hover()
    end,
    desc = "[H]over code"
  },
  { "<leader>li",  "<cmd>Telescope lsp_implementations<cr>",    desc = "Show [I]mplementation" },
  { "<leader>lm",  "<cmd>Mason<cr>",                            desc = "[M]anage LSP" },
  { "<leader>lp",  "<cmd>Telescope spell_suggest<cr>",          desc = "Show s[P]ell sugestions" },
  { "<leader>lr",  "<cmd>Telescope lsp_references<cr>",         desc = "Show [R]eferences" },
  { "<leader>ls",  "<cmd>lua vim.lsp.buf.signature_help()<cr>", desc = "[S]ignature help" },
  { "<leader>m",   group = "Marks" },
  { "<leader>ma",  "<cmd>RecallMark<CR>",                       desc = "[A]dd Mark" },
  { "<leader>mc",  "<cmd>RecallClear<CR>",                      desc = "[C]lear Marks" },
  { "<leader>md",  "<cmd>RecallUnmark<CR>",                     desc = "[D]elete Mark" },
  { "<leader>ml",  "<cmd>Telescope recall<CR>",                 desc = "[L]ist Marks" },
  { "<leader>mm",  "<cmd>RecallToggle<CR>",                     desc = "Toggle [M]ark" },
  { "<leader>mn",  "<cmd>RecallNext<CR>",                       desc = "Go to [N]ext Mark" },
  { "<leader>mp",  "<cmd>RecallPrevious<CR>",                   desc = "Go to [P]revious Mark" },
  { "<leader>mt",  "<cmd>RecallToggle<CR>",                     desc = "[T]oggle Mark" },
  { "<leader>n",   group = "Notes" },
  { "<leader>nn",  desc = "+New note" },
  { "<leader>nnj", desc = "+Journal" },
  {
    "<leader>nnjd",
    function()
      require("zk.commands").get("ZkNew")({ dir = "journal/daily", date = "today" })
    end,
    desc = "New [D]aily note"
  },
  {
    "<leader>nnjm",
    function()
      require("zk.commands").get("ZkNew")({ dir = "journal/monthly", date = "today" })
    end,
    desc = "New [m]onthly note"
  },
  {
    "<leader>nnn",
    function()
      require("zk.commands").get("ZkNew")({ title = vim.fn.input("Título: ") })
    end,
    desc = "[N]ew note"
  },
  { "<leader>nns", desc = "+Study" },
  {
    "<leader>nnsj",
    function()
      require("zk.commands").get("ZkNew")({
        dir = "jiu-jitsu",
        extra = { tags = "#jiu-jitsu#" },
        title = vim.fn.input("Título: "),
      })
    end,
    desc = "New [J]iu-jitsu note"
  },
  {
    "<leader>nnsl",
    function()
      require("zk.commands").get("ZkNew")({
        dir = "latim",
        extra = { tags = "#latim #gramatica" },
        title = vim.fn.input("Título: "),
      })
    end,
    desc = "New [l]atim note"
  },
  {
    "<leader>nnsw",
    function()
      require("zk.commands").get("ZkNew")({ dir = "work", title = vim.fn.input("Título: ") })
    end,
    desc = "New [W]ork note"
  },
  { "<leader>nnz", desc = "+Zettelkasten" },
  {
    "<leader>nnzf",
    function()
      require("zk.commands").get("ZkNew")({ dir = "fleeting", title = vim.fn.input("Título: ") })
    end,
    desc = "New [F]leeting note"
  },
  {
    "<leader>nnzl",
    function()
      require("zk.commands").get("ZkNew")({
        dir = "literature",
        title = vim.fn.input("Título: "),
      })
    end,
    desc = "New [L]iterature note"
  },
  {
    "<leader>nnzm",
    function()
      require("zk.commands").get("ZkNew")({ dir = "maybe", title = vim.fn.input("Título: ") })
    end,
    desc = "New [M]aybe note"
  },
  {
    "<leader>nnzp",
    function()
      require("zk.commands").get("ZkNew")({ dir = "permanent", title = vim.fn.input("Título: ") })
    end,
    desc = "New [P]ermanent note"
  },
  {
    "<leader>nnzr",
    function()
      require("zk.commands").get("ZkNew")({ dir = "raw", title = vim.fn.input("Título: ") })
    end,
    desc = "New [R]aw highlight"
  },
  { "<leader>nr", group = "repository" },
  {
    "<leader>nrc",
    function()
      vim.fn.system("zk save")
    end,
    desc = "[C]ommit changes"
  },
  {
    "<leader>nrs",
    function()
      vim.fn.system("zk ss")
    end,
    desc = "[S]ave and [S]ync repository"
  },
  {
    "<leader>nru",
    function()
      vim.fn.system("zk sync")
    end,
    desc = "[U]pdate repository"
  },
  { "<leader>ns", "<cmd>ZkNotes<cr>",        desc = "[S]earch note" },
  { "<leader>o",  group = "open" },
  { "<leader>op", "<cmd>NvimTreeToggle<cr>", desc = "[P]roject sidebar" },
  {
    "<leader>ot",
    function()
      select_term(1)
    end,
    desc = "[T]erminal"
  },
  { "<leader>p",  group = "Projects" },
  { "<leader>pf", "<cmd>Telescope find_files<cr>",                        desc = "Find [F]ile" },
  { "<leader>pp", "<cmd>Telescope projects<cr>",                          desc = "Open [P]roject" },
  { "<leader>ps", "<cmd>Telescope live_grep<cr>",                         desc = "[S]earch in project" },
  { "<leader>r",  group = "Rest" },
  { "<leader>rl", "<Plug>RestNvimLast",                                   desc = "run [L]ast request" },
  { "<leader>rp", "<Plug>RestNvimPreview",                                desc = "[P]preview request" },
  { "<leader>rr", "<Plug>RestNvim",                                       desc = "[R]un request" },
  { "<leader>s",  group = "Search" },
  { "<leader>sf", "<cmd>Telescope find_files<cr>",                        desc = "Find [F]ile" },
  { "<leader>sp", "<cmd>Telescope projects<cr>",                          desc = "Open [P]roject" },
  { "<leader>sr", ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>", desc = "Search and [R]eplace" },
  { "<leader>ss", "<cmd>Telescope live_grep<cr>",                         desc = "[S]earch in project" },
  { "<leader>sw", "<cmd>Telescope grep_string<cr>",                       desc = "Search [W]ord in Project" },
  { "<leader>v",  group = "Visual" },
  { "<leader>vc", "<cmd>Telescope colorscheme<cr>",                       desc = "Select [C]olorscheme" },
  { "<leader>vd", "<cmd>set background=dark<cr>",                         desc = "Set [D]ark background" },
  { "<leader>vl", "<cmd>set background=light<cr>",                        desc = "Set [L]ight background" },
})

require("telescope").load_extension("projects")
require("telescope").load_extension("harpoon")
require("telescope").load_extension("recall")

local lsp = require("lsp-zero").preset({})
lsp.extend_lspconfig()

lsp.on_attach(function(client, bufnr)
  -- see :help lsp-zero-keybindings
  -- to learn the available actions
  lsp.default_keymaps({
    buffer = bufnr,
    preserve_mappings = false,
  })
end)

require("mason").setup({})
require("mason-lspconfig").setup({
  ensure_installed = { "lua_ls", "zk", "biome", "intelephense" },
  handlers = {
    lsp.default_setup,
  },
})

lsp.setup()

vim.diagnostic.config({
  virtual_lines = true,
  virtual_text = true,
  float = {
    source = true,
  },
})
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float()
  end,
})

vim.filetype.add({ extension = { p8 = "p8" } })
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'blade' },
  callback = function() vim.treesitter.start() end,
})
vim.treesitter.language.register("lua", "p8")
vim.env.ZK_NOTEBOOK_DIR = os.getenv("HOME") .. "/arquivos/zk"
vim.env.ZK_NOTEBOOK_DIR = os.getenv("HOME") .. "/arquivos/zk"
vim.treesitter.language.register("lua", "p8")
vim.env.ZK_NOTEBOOK_DIR = os.getenv("HOME") .. "/arquivos/zk"
vim.env.ZK_NOTEBOOK_DIR = os.getenv("HOME") .. "/arquivos/zk"
