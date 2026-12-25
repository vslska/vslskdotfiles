-- init lazy --
require("config.lazy")

-- termcolor --
vim.opt.termguicolors = true

-- always show the sign column --
vim.opt.signcolumn = "yes"

-- key leader --
vim.g.mapleader = " "

-- split --
vim.keymap.set("n", "<leader>sh", ":split<CR>")
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>")

-- clipboard --
vim.opt.clipboard = "unnamedplus" -- yank in buffer

-- column --
vim.opt.colorcolumn = "120"

vim.api.nvim_set_hl ( 0, "ColorColumn", { bg = "#4c4f69"} )

-- neo-tree  --
vim.keymap.set("n", "<leader>e", "<Cmd>Neotree<CR>")

require("neo-tree").setup({
  close_if_last_window = false,
  enable_git_status = true,
  window = {
    position = "left",
    width = 25,
    mapping_options = {
      noremap = true,
      nowait = true,
    },
  },
  filesystem = {
    follow_current_file = {
      enable = true,
    },
    filtered_items = {
      visible = true,                    -- показать скрытые
      hide_gitignore = false,
      hide_dotfiles = false,
    },
  },
})

----------------------------------
---------------- lsp -------------
vim.lsp.config('*', {
  root_markers = { '.git' },
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

vim.lsp.config('*', {
  root_markers = { '.git' }
})

-- python --
vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
})
vim.lsp.enable('pyright')

-- lua --
vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server', '--stdio' },
  filetypes = {'lua'},
})
vim.lsp.enable('lua_ls')

-- tofu --
vim.lsp.config['tofu_ls'] = {
  cmd = { 'tofu-ls', 'serve' },
  filetypes = { 'terraform', 'terraform-vars', 'tf' },
  root_markers = {'.terraform', '.git'},
}

vim.lsp.enable('tofu_ls')


-- ansible --

vim.filetype.add({
  pattern = {
    ['.*/playbooks/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/roles/.*/tasks/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/roles/.*/handlers/.*%.ya?ml'] = 'yaml.ansible',
    ['.*/group_vars/.*'] = 'yaml.ansible',
    ['.*/host_vars/.*'] = 'yaml.ansible',
    ['.*playbook.*%.ya?ml'] = 'yaml.ansible',
  },
})

-- yaml (K8s, Docker, CI) --
vim.lsp.config('yamlls', {
  cmd = { 'yaml-language-server', '--stdio' },
  filetypes = { 'yaml' },
  settings = {
    yaml = {
      schemaStore = {
        enable = true,
        url = "https://schemastore.org",
      },
      schemas = {
        kubernetes = {
          "k8s/**/*.yaml",
          "kubernetes/**/*.yaml",
          "*deployment*.yaml",
          "*service*.yaml",
          "*ingress*.yaml",
        },
      },
      validate = true,
      completion = true,
    },
  },
})
vim.lsp.enable('yamlls')

-- ansible --
vim.lsp.config('ansiblels', {
  cmd = { 'ansible-language-server', '--stdio' },
  filetypes = { 'yaml.ansible' },
  root_markers = { 'ansible.cfg', '.ansible-lint', '.git' },
  settings = {
    ansible = {
      ansible = {
        path = 'ansible',
      },
      executionEnvironment = {
        enabled = false,
      },
      python = {
        interpreterPath = 'python3',
      },
      validation = {
        enabled = true,
        lint = {
          enabled = true,
          path = 'ansible-lint',
        },
      },
    },
  },
})
vim.lsp.enable('ansiblels')
