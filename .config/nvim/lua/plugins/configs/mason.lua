local M = {}

M.setup = function()
  local mason = require("mason")
  local mason_tool_installer = require("mason-tool-installer")

  mason.setup({
    PATH = "skip",
    ui = {
      icons = {
        package_pending = " ",
        package_installed = "󰄳 ",
        package_uninstalled = " 󰚌",
      },
      keymaps = {
        toggle_server_expand = "<CR>",
        install_server = "i",
        update_server = "u",
        check_server_version = "c",
        update_all_servers = "U",
        check_outdated_servers = "C",
        uninstall_server = "X",
        cancel_installation = "<C-c>",
      },
    },
    max_concurrent_installers = 10,
  })

  mason_tool_installer.setup({
      ensure_installed = {
        -- Lua is mainly for tooling configs
        -- C/C++ is mainly for tooling builds and minor edits
        -- Python, Go, Lua, C/C++ LSP's
        "python-lsp-server", "gopls", "lua-language-server", "clangd",
        --"cmake-language-server",
        -- Python, Go, Lua, C/C++ Formatters
        "black", "goimports", "golines", "gofumpt", "stylua", "clang-format", "cmakelang",
        -- Python, Go, C/C++ Linters
        "pylint", "golangci-lint", "cpplint", "sonarlint-language-server",
        -- Python docstrings and Go test generation
        "pyment", "gotests",
        -- Shell LSP's
        "bash-language-server", "powershell-editor-services",
        -- Shell Formatters
        "shfmt",
        -- Shell Linters
        "shellcheck",
        -- DB's LSP
        "sqlls",
        -- DB's formatter
        "sql-formatter",
        -- DB's linter
        "sqlfluff",
        -- Config and markup LSPs
        "json-lsp", "yaml-language-server", "lemminx", "tombi", "html-lsp",
        -- Config and markup formatters
        "yamlfmt", "xmlformatter",
        -- Prettier for JSON and HTML
        "prettier",
        -- Config and markup linters
        "jsonlint", "yamllint",
        -- Debuggers (bash, python, go, C/C++)
        "bash-debug-adapter", "debugpy", "delve", "go-debug-adapter", "codelldb",
        -- Infrastructure LSPs
        "puppet-editor-services", "ansible-language-server", "terraform-ls",
        "dockerfile-language-server", "docker-compose-language-service",
        --"nginx-language-server",
        -- Infrastructure linters
        "ansible-lint",
        -- JavaScript and TypeScript LSP
        "typescript-language-server",
        -- JavaScript and TypeScript formatter
        -- Links to prettier
        -- Markdown LSPs
        "marksman", "markdown-oxide",
        -- Grammar and spelling LSP
        "ltex-ls",
        -- Documentation linter
        "vale",
      },
    auto_update = false,
    run_on_start = true,
  })
end

return M
