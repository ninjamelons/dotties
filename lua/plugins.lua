local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug('Mofiqul/vscode.nvim')

Plug('MunifTanjim/nui.nvim')
Plug('nvim-lualine/lualine.nvim')
Plug('topaxi/pipeline.nvim')
Plug('lukas-reineke/indent-blankline.nvim')
Plug('preservim/nerdtree')

Plug('krissen/output-panel.nvim')

--Plug('OXY2DEV/markview.nvim')

Plug('lervag/vimtex')

Plug('sindrets/diffview.nvim')
Plug('akinsho/git-conflict.nvim')
Plug('lewis6991/gitsigns.nvim')
Plug('isakbm/gitgraph.nvim')
Plug('natecraddock/workspaces.nvim')
Plug('natecraddock/sessions.nvim')

Plug('RRethy/vim-illuminate')
Plug('tpope/vim-fugitive')
Plug('windwp/nvim-autopairs')
Plug('nvim-treesitter/nvim-treesitter', { branch = "main" })
Plug('mg979/vim-visual-multi', { branch = "master" })
Plug('smjonas/inc-rename.nvim')

Plug('junegunn/fzf', { ['do'] = vim.fn['fzf#install'] })
Plug('ibhagwan/fzf-lua', { branch = 'main' })
Plug('nvim-tree/nvim-web-devicons')

Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/cmp-nvim-lsp')
Plug('hrsh7th/cmp-buffer')
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline')
Plug('hrsh7th/nvim-cmp')

Plug('mfussenegger/nvim-dap')
Plug('nvim-neotest/nvim-nio')
Plug('rcarriga/nvim-dap-ui')
Plug('stevearc/overseer.nvim')
Plug('fm39hz/nvim-dap-godot-mono')
Plug('theHamsta/nvim-dap-virtual-text')
Plug('leoluz/nvim-dap-go')
Plug('ravsii/nvim-dap-envfile')

Plug('L3MON4D3/LuaSnip')
Plug('saadparwaiz1/cmp_luasnip')

Plug('nvim-lua/plenary.nvim')
Plug('pmizio/typescript-tools.nvim')

Plug('LuaLS/lua-language-server')

Plug('Saecki/crates.nvim')

Plug('ray-x/go.nvim')

Plug('varnishcache-friends/vim-varnish')
Plug('towolf/vim-helm', { ft = 'helm' })

Plug('CopilotC-Nvim/CopilotChat.nvim')
Plug('ravitemer/mcphub.nvim')

vim.call('plug#end')

vim.opt.title = true
vim.api.nvim_create_autocmd({"BufEnter"}, {
  callback = function()
    local pwd = vim.fn.getcwd()
    vim.opt.titlestring = 'nvim - ' .. pwd .. ' - %{expand("%:p:.")}'
  end
})

-- Misc Plugins
local FzfLua = require('fzf-lua')
FzfLua.register_ui_select()
FzfLua.setup({
  actions = {
    files = {
      ["enter"]       = FzfLua.actions.file_edit_or_qf,
      ["ctrl-s"]      = FzfLua.actions.file_split,
      ["ctrl-v"]      = FzfLua.actions.file_vsplit,
      ["ctrl-t"]      = FzfLua.actions.file_tabedit,
      ["ctrl-alt-q"]       = FzfLua.actions.file_sel_to_qf,
      ["ctrl-alt-Q"]       = FzfLua.actions.file_sel_to_ll,
      ["ctrl-alt-i"]       = FzfLua.actions.toggle_ignore,
      ["ctrl-alt-h"]       = FzfLua.actions.toggle_hidden,
      ["ctrl-alt-f"]       = FzfLua.actions.toggle_follow,
    }
  }
})
require("CopilotChat").setup({
  model = "claude-opus-5.5",
  trusted_tools = {
    'file', 'glob', 'grep', 'diff', 'gitdiff',
    'neovim_Buffer', 'neovim_Diagnostics__Buffer', 'neovim_Diagnostics__Workspace',
    'neovim_Workspace', 'neovim_delete_items', 'neovim_edit_file',
    'neovim_find_files', 'neovim_list_directory', 'neovim_move_item',
    'neovim_read_file', 'neovim_read_multiple_files', 'neovim_write_file',
    },
  diff = "unified",
  window = {
    layout = 'vertical',
    width = 100,
  },
  instruction_files = {
    ".github/copilot-instructions.md",
    "AGENTS.md",
    "README.md",
  }
})

require('mcphub').setup({
  extensions = {
    copilotchat = {
      enabled = true,
      convert_tools_to_functions = true,
      convert_resources_to_functions = true,
      add_mcp_prefix = false,
    }
  },
})

vim.o.background = 'dark'
require('vscode').setup({
  underline_links = true,
  terminal_colors = true,
})
require('vscode').load()

require('pipeline').setup({
  build = 'yq',
})
require('lualine').setup({
  sections = {
    lualine_a = {
      { 'pipeline' }
    }
  },
  options = {
    theme = 'vscode',
  }
})

require("dapui").setup({
  layouts = { {
    elements = { {
        id = "scopes",
        size = 0.25
      }, {
        id = "breakpoints",
        size = 0.25
      }, {
        id = "stacks",
        size = 0.25
      }, {
        id = "watches",
        size = 0.25
      } },
    position = "right",
    size = 40
  }, {
    elements = { {
        id = "repl",
        size = 1.0
      } },
    position = "bottom",
    size = 10
  } }
})


require("output-panel").setup({
  auto_open = {
    enabled = true
  },
  notifications = {
    enabled = false,
  }
})

require("illuminate")

local iblhooks = require('ibl.hooks')
require('ibl').setup({
  scope = { highlight = { "Normal" } },
  viewport_buffer = {
    min = 100
  }
})
iblhooks.register(iblhooks.type.SCOPE_HIGHLIGHT, iblhooks.builtin.scope_highlight_from_extmark)
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = { 'diffview://*' },
  callback = function (ev)
    vim.api.nvim_buf_set_keymap(ev.buf, 'n', '<ESC>', ':DiffviewClose<CR>', { noremap = true, silent = true, nowait = true })
  end
})
vim.api.nvim_set_keymap('n', '<leader>dfo', ':DiffviewOpen<CR>', { noremap = true, silent = true, nowait = true })
vim.api.nvim_set_keymap('n', '<leader>dff', ':DiffviewFileHistory<CR>', { noremap = true, silent = true, nowait = true })
require('git-conflict').setup()
require('gitsigns').setup {
  on_attach = function(buf)
    vim.api.nvim_buf_set_keymap(buf, 'n', ']c', ':Gitsigns next_hunk<CR>', { noremap = true })
    vim.api.nvim_buf_set_keymap(buf, 'n', '[c', ':Gitsigns prev_hunk<CR>', { noremap = true })
  end,
  current_line_blame = true,
}
require('gitgraph').setup({
  hooks = {
    on_select_commit = function (commit)
      vim.notify("DiffviewOpen " .. commit.hash .. "^!")
      vim.cmd(":DiffviewOpen " .. commit.hash .. "^!")
    end,
    on_select_range_commit = function (from, to)
      vim.notify("DiffviewOpen " .. from.hash .. "~1.." .. to.hash)
      vim.cmd(":DiffviewOpen " .. from.hash .. "~1.." .. to.hash)
    end
  },
  symbols = {
    merge_commit = '',
    commit = '',
    merge_commit_end = '',
    commit_end = '',

    -- Advanced symbols
    GVER = '',
    GHOR = '',
    GCLD = '',
    GCRD = '╭',
    GCLU = '',
    GCRU = '',
    GLRU = '',
    GLRD = '',
    GLUD = '',
    GRUD = '',
    GFORKU = '',
    GFORKD = '',
    GRUDCD = '',
    GRUDCU = '',
    GLUDCD = '',
    GLUDCU = '',
    GLRDCL = '',
    GLRDCR = '',
    GLRUCL = '',
    GLRUCR = '',
  },
})
local function floating_git_graph()
  local buf = vim.api.nvim_create_buf(false, true)
  local width = vim.fn.winwidth(0) - 10
  local height = vim.fn.winheight(0) - 10
  local win = vim.api.nvim_open_win(buf, true, { relative="win", width=width, height=height, bufpos={5,5}, border="rounded" })

  require('gitgraph').draw({}, { all = true, max_count = 5000 })

  local graphbuf = require('gitgraph.draw').buf
  if type(graphbuf) == "number" then
    vim.api.nvim_buf_set_keymap(graphbuf, 'n', '<ESC>', ':q<CR>', { noremap = true, silent = true, nowait = true })
  else
    vim.api.nvim_win_close(win, true)
  end
end
vim.keymap.set("n", "<leader>gl", floating_git_graph, { noremap = true })

require('nvim-autopairs').setup()

local ts = require("nvim-treesitter")
ts.setup({
  indent = { enable = false },
  autotag = { enable = true, enable_close_on_slash = false },
})

local ensure_installed = { "lua", "javascript", "go", "typescript", "yaml", "gotmpl", "helm", "r" , "gdscript" }
local already_installed = ts.get_installed()

local to_install = vim
  .iter(ensure_installed)
  :filter(function(parser) return not vim.tbl_contains(already_installed, parser) end)
  :totable()

if #to_install > 0 then ts.install(to_install) end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("EnableTreesitterHighlighting", { clear = true }),
  desc = "Try to enable tree-sitter syntax highlighting",
  pattern = "*", -- run on *all* filetypes
  callback = function()
    pcall(function() vim.treesitter.start() end)
  end,
})

require("inc_rename").setup()

require("fzf_workspaces")

local id = nil
vim.api.nvim_create_user_command("PlantUML",
  function(opts)
    if id == nil then
      id = vim.api.nvim_create_autocmd("BufWritePost", {
        pattern = '*',
        callback = function()
          local filepath = vim.fn.expand("%")

          if string.sub(filepath, -5) ~= ".puml" then
            return
          end

          vim.cmd("silent !plantuml --output-dir /tmp " .. filepath)
          local pgrep = vim.system({ "pgrep", "eog" }):wait()
          if pgrep.stdout == "" then
            vim.system({ "zsh", "-c", "eog " .. "/tmp/" .. string.sub(filepath:gsub('.*%/', ''), 0, -6) .. ".png" })
          end
        end,
      })
    else
      vim.api.nvim_del_autocmd(id)
      id = nil
    end
  end,
  { })

-- Keymaps
vim.api.nvim_set_keymap('n', '<C-ø>', '', { noremap = true, callback = function ()
  vim.cmd("silent !kitty &")
end
})

vim.api.nvim_set_keymap("n", "<leader>rn", ":IncRename ", { noremap = true })
vim.api.nvim_set_keymap("n", "<leader>t", ":tabnew | terminal<CR> | :startinsert<CR>", { noremap = true })
vim.api.nvim_set_keymap("t", "<C-\\>l", "<C-\\><C-n> :q <CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-w><C-l>", ":tabnext<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-w><C-h>", ":tabprevious<CR>", { noremap = true })

-- FzfLua keymaps
vim.api.nvim_set_keymap('n', '<C-p>', ':FzfLua files winopts.fullscreen=true winopts.preview.wrap=true<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-g>', ':FzfLua live_grep winopts.fullscreen=true winopts.preview.wrap=true<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-\\>', ':FzfLua buffers winopts.fullscreen=true winopts.preview.wrap=true<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-k>', ':FzfLua builtin winopts.fullscreen=true winopts.preview.wrap=true<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-æ>', ':FzfLua lsp_references winopts.fullscreen=true winopts.preview.wrap=true<CR>', { noremap = true })

-- Ctrl Arrow keys (insert/command modes)
vim.api.nvim_set_keymap('i', '<C-h>', '<Left>', { noremap = true })
vim.api.nvim_set_keymap('i', '<C-j>', '<Down>', { noremap = true })
vim.api.nvim_set_keymap('i', '<C-k>', '<Up>', { noremap = true })
vim.api.nvim_set_keymap('i', '<C-l>', '<Right>', { noremap = true })

vim.api.nvim_set_keymap('c', '<C-h>', '<Left>', { noremap = true })
vim.api.nvim_set_keymap('c', '<C-j>', '<Down>', { noremap = true })
vim.api.nvim_set_keymap('c', '<C-k>', '<Up>', { noremap = true })
vim.api.nvim_set_keymap('c', '<C-l>', '<Right>', { noremap = true })

-- Buffer navigation
vim.api.nvim_set_keymap('n', '<Leader><Leader>', '<C-^>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-,>', ':bp<CR>', { noremap = true })
vim.api.nvim_set_keymap('n', '<C-.>', ':bn<CR>', { noremap = true })

-- Intellisense/snippets
local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  window = {
    -- completion = cmp.config.window.bordered(),
    -- documentation = cmp.config.window.bordered(),
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' }
  }
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' }
  }, {
    { name = 'cmdline' }
  }),
  matching = { disallow_symbol_nonprefix_matching = false }
})

-- LSP config
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup('trim_whitespaces', { clear = true }),
  desc = "Trim trailing spaces",
  pattern = "bash,javascript,typescript",
  callback = function()
    vim.api.nvim_create_autocmd('BufWritePre', {
      pattern = '<buffer>',
      callback = function()
        local curpos = vim.api.nvim_win_get_cursor(0)
        vim.cmd([[keeppatterns %s/\s\+$//e]])
        vim.api.nvim_win_set_cursor(0, curpos)
      end,
    })
  end,
  group = format_sync_grp,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.api.nvim_buf_set_keymap(args.buf, 'n', ']g', ':lua vim.diagnostic.goto_next()<CR>', { noremap = true })
    vim.api.nvim_buf_set_keymap(args.buf, 'n', '[g', ':lua vim.diagnostic.goto_prev()<CR>', { noremap = true })
    vim.api.nvim_buf_set_keymap(args.buf, 'n', '<C-å>', ':lua vim.lsp.buf.code_action()<CR>', { noremap = true })
    vim.api.nvim_buf_set_keymap(args.buf, 'n', 'å', ':lua vim.lsp.buf.hover()<CR>', { noremap = true })
    vim.api.nvim_buf_set_keymap(args.buf, 'n', 'gl', ':lua vim.diagnostic.open_float()<CR>', { noremap = true })

    -- Quickfix lsp recommendation
    local function quickfix()
      vim.lsp.buf.code_action({
        filter = function(a) return a.isPreferred end,
        apply = true
      })
    end
    vim.keymap.set('n', '<leader>qf', quickfix, { noremap=true, silent=true })
  end
})

require("go").setup()
local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    require('go.format').gofmt()
    require('go.format').goimports()
  end,
  group = format_sync_grp,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config("lua_ls", {
  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if path ~= vim.fn.stdpath('config') and (vim.uv.fs_stat(path..'/.luarc.json') or vim.uv.fs_stat(path..'/.luarc.jsonc')) then
        return
      end
    end

    client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
      runtime = {
        -- Tell the language server which version of Lua you're using
        -- (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT'
      },
      -- Make the server aware of Neovim runtime files
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath("config") .. "/lua",
          "/usr/share/hypr/stubs/"
          -- Depending on the usage, you might want to add additional paths here.
          -- "${3rd}/luv/library"
          -- "${3rd}/busted/library",
        }
        -- or pull in all of 'runtimepath'. NOTE: this is a lot slower and will cause issues when working on your own configuration (see https://github.com/neovim/nvim-lspconfig/issues/3189)
        -- library = vim.api.nvim_get_runtime_file("", true)
      }
    })
  end,
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim', 'hl' }
      }
    }
  },
  capabilities = capabilities,
  filetypes = { 'lua' }
})
vim.lsp.config("ts_ls", {
  capabilities = capabilities,
  filetypes = { 'ts', 'js', 'typescript', 'javascript' }
})
vim.lsp.config("svelte", {
  capabilities = capabilities,
  filetypes = { 'svelte', "server.ts" }
})
vim.lsp.config("pyright", {
  capabilities = capabilities,
  filetypes = { 'py', 'python' }
})
vim.lsp.config("kotlin_language_server", {
  capabilities = capabilities,
  filetypes = { 'kt', 'kotlin' }
})
vim.lsp.config("java_language_server", {
  capabilities = capabilities,
  filetypes = { 'java' },
  cmd = { vim.fn.expand('~') .. '/Repos/java-language-server/dist/lang_server_linux.sh' }
})
local gopls_root_dir = vim.lsp.config.gopls and vim.lsp.config.gopls.root_dir
vim.lsp.config("gopls", {
  capabilities = capabilities,
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  root_dir = function(bufnr, on_dir)
    if vim.api.nvim_buf_get_name(bufnr):match('^%a[%w+.-]*://') then
      return -- diffview://, fugitive://, ... have no file:// URI
    end
    if type(gopls_root_dir) == 'function' then
      return gopls_root_dir(bufnr, on_dir)
    end
    on_dir(vim.fs.root(bufnr, { 'go.work', 'go.mod', '.git' }))
  end,
})
vim.lsp.config("r_language_server", {
  capabilities = capabilities,
  filetypes = { 'r', 'R', 'rmd' }
})
vim.lsp.config("terraform-ls", {
  capabilities = capabilities,
  filetypes = { 'terraform', 'tf', 'terraform-vars'}
})

vim.lsp.config("roslyn_ls", {
  capabilities = capabilities,
  filetypes = { 'cs', 'csharp' },
  settings = {
    ['csharp|inlay_hints'] = {
      csharp_enable_inlay_hints_for_implicit_object_creation = true,
      csharp_enable_inlay_hints_for_implicit_variable_types = true,
      csharp_enable_inlay_hints_for_lambda_parameter_types = true,
      csharp_enable_inlay_hints_for_types = true,
      dotnet_enable_inlay_hints_for_indexer_parameters = true,
      dotnet_enable_inlay_hints_for_literal_parameters = true,
      dotnet_enable_inlay_hints_for_object_creation_parameters = true,
      dotnet_enable_inlay_hints_for_other_parameters = true,
      dotnet_enable_inlay_hints_for_parameters = true,
    },
  },
})
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.cs",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
--vim.api.nvim_create_autocmd("BufWritePost", {
--  pattern = "*.cs",
--  callback = function (args)
--    local root_dir = vim.fs.dirname(vim.fs.find({ 'project.godot' }, { upward = true })[1])
--
--    if root_dir then
--      require("output-panel").run({
--        cmd = { "dotnet", "build" }
--      })
--    end
--  end
--})
vim.api.nvim_set_keymap('n', '<leader>db', ':lua require("output-panel").run({ cmd = { "dotnet", "build" }})<CR>', { noremap = true, silent = true, nowait = true })

vim.lsp.config("gdscript", {})
vim.lsp.config("gdshader_lsp", {})

-- TODO - Maybe remove, maybe conditionally load another way
--require("unity")

-- https://www.reddit.com/r/neovim/comments/13ski66/neovim_configuration_for_godot_4_lsp_as_simple_as/
local gdport = os.getenv('GDScript_Port') or '6005'
local gdcmd = vim.lsp.rpc.connect('127.0.0.1', tonumber(gdport))
local gdserver

vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    local isgodotdir = vim.fs.dirname(vim.fs.find({ 'project.godot' }, { upward = true })[1])
    local isrunning = vim.fs.find({ "godot.pipe" }, { path = "/tmp/", type = "socket" })[1]
    if isgodotdir ~= nil and isrunning == nil then
      vim.api.nvim_command('echo serverstart("/tmp/godot.pipe")')
    end
  end
})

vim.api.nvim_create_autocmd('BufEnter', {
  pattern = "*.gd",
  callback = function()
    -- TODO - figure out why it stops working when godot closes and opens
    if gdserver ~= nil then
      vim.lsp.start({
        name = 'Godot',
        cmd = function(dispatchers)
          gdserver = gdcmd(dispatchers)
          return gdserver
        end,
        root_dir = vim.fs.dirname(vim.fs.find({ 'project.godot' }, { upward = true })[1]),
      })
    end
  end
})

local envFile = require("nvim-dap-envfile")

local dap = require('dap')
dap.adapters.godot = {
  type = 'server',
  host = '127.0.0.1',
  port = 6006,
}
dap.configurations.gdscript = {
  {
    type = 'godot',
    request = 'launch',
    name = 'Launch scene',
    project = '${workspaceFolder}',
    launch_scene = true,
  },
}
require("nvim-dap-virtual-text").setup()
require("dap-godot-mono").setup({
  godot = {
    godot_executable = "/usr/bin/godot-mono",
  }
})

function workspaceEnv()
  if vim.fn.filereadable(vim.uv.cwd() .. "/.env") == 0 then
    return {}
  end

  local env = envFile.load_env_file(vim.uv.cwd() .. "/.env")
  return env
end

dap.configurations.go = {
  {
    type = "go",
    name = "Debug Package w/ .env",
    request = "launch",
    program = "${fileDirname}",
    env = workspaceEnv(),
  },
}
require("dap-go").setup()

local dap, dapui = require("dap"), require("dapui")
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

vim.api.nvim_set_keymap("n", "<F5>", ":DapNew<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F7>", ":DapPause<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F8>", ":DapStop<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F9>", ":DapToggleBreakpoint<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F10>", ":DapStepOver<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F11>", ":DapStepInto<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F12>", ":DapContinue<CR>", { noremap = true })
vim.api.nvim_set_keymap("n", "<F2>", ":lua require'dap'.repl.open()<CR><C-w>j", { noremap = true })

-- https://github.com/datreeio/CRDs-catalog/tree/main
-- https://www.arthurkoziel.com/json-schemas-in-neovim/
vim.lsp.config("helm_ls", {
  capabilities = capabilities,
  filetypes = { 'yaml' }
})

-- https://www.npmjs.com/package/fastly-vcl-lsp
-- https://vi.stackexchange.com/questions/42926/how-do-i-add-a-custom-lsp-to-nvim-lspconfig
require('lspconfig.configs').fastly_vcl_lsp = {
  default_config = {
    name = 'fastly-vcl-lsp',
    cmd = { 'node', '/usr/lib/node_modules/fastly-vcl-lsp/out/server.js', '--stdio' },
    root_dir = require('lspconfig.util').root_pattern('.git', '*.vcl'),
    filetypes = { 'vcl' }
  }
}
vim.lsp.config("fastly_vcl_lsp", {
  capabilities = capabilities,
  filetypes = { 'vcl' }
})
vim.lsp.enable({
  "gopls",
  "fastly_vcl_lsp",
  "helm_ls",
  "gdscript",
  "gdshader_lsp",
  "lua_ls",
  "ts_ls",
  "pyright",
  "kotlin_language_server",
  "java_language_server",
  "r_language_server",
  "roslyn_ls",
})
