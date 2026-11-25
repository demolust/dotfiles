local M = {}

M.setup = function()
  local keymaps = require("plugins.configs.keymaps").lspconfig

  -- Define on_attach (Sets keymaps when LSP connects)
  local on_attach = function(client, bufnr)
    for _, keys in ipairs(keymaps) do
      local opts = { buffer = bufnr, desc = keys.desc }
      vim.keymap.set(keys.mode or "n", keys[1], keys[2], opts)
    end
  end

  -- Define Capabilities (Standard for nvim-cmp)
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  local status_ok, blink = pcall(require, "blink.cmp")
  if status_ok then
    capabilities = blink.get_lsp_capabilities(capabilities)
  end

  -- Apply global defaults (Neovim 0.11+ style)
  -- Use "*" to apply on_attach and capabilities to every enabled server
  vim.lsp.config("*", {
    on_attach = on_attach,
    capabilities = capabilities,
  })

  -- Server Specific Configurations
  --Pwsh
  local pwsh_es_path = vim.fs.joinpath(vim.g.mason_package_path, "powershell-editor-services")
  vim.lsp.config("powershell_es", {
    bundle_path = pwsh_es_path,
    init_options = { enableProfileLoading = false },
  })

  -- Go
  vim.lsp.config("gopls", {
    settings = {
      gopls = {
        completeUnimported = true,
        usePlaceholders = true,
        analyses = { unusedparams = true },
      },
    },
  })

  -- ltex
  vim.lsp.config("ltex", {
    cmd = { "ltex-ls" },
    settings = {
      ltex = {
        checkFrequency = "save",
        language = "en-US",
        enabled = true,
      },
    },
    filetypes = { "bibtex", "gitcommit", "org", "markdown", "text" },
  })

  -- Kubernetes schemas for manifest directories
  vim.lsp.config("yamlls", {
    settings = {
      yaml = {
        schemas = {
          kubernetes = {
            "**/k8s/**/*.yaml",
            "**/k8s/**/*.yml",
            "**/kubernetes/**/*.yaml",
            "**/kubernetes/**/*.yml",
            "!**/templates/**",
            "!**/Chart.yaml",
            "!**/values*.yaml",
            "!**/values*.yml",
            "!**/kustomization.yaml",
            "!**/kustomization.yml",
          },
        },
      },
    },
  })

  -- terraformls currently enables code lenses through an API introduced
  -- after Neovim 0.11. Guard it so the server can still attach on 0.11
  vim.lsp.config("terraformls", {
    init_options = {
      ignoreSingleFileWarning = true,
    },
    on_attach = {
      on_attach,
      function(_, bufnr)
        if vim.lsp.codelens.enable then
          vim.lsp.codelens.enable(true, { bufnr = bufnr })
        end
      end,
    },
  })

  -- Servers to enable
  local servers = {
    "clangd", "cmake", "sqlls", "jsonls", "yamlls",
    "lemminx", "html", "lua_ls", "bashls", "awk_ls", "pylsp",
    "ts_ls", "puppet", "ansiblels", "terraformls", "tombi",
    "dockerls", "docker_compose_language_service", "nginx_language_server",
    "gopls", "ltex", "powershell_es",
    -- ASM support for builds and minor edits
    --"asm_lsp",
  }

  -- Enable everything
  -- Neovim 0.11+ only
  vim.lsp.enable(servers)
end

return M
