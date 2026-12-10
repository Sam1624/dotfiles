return {
    -- QML LSP through the standard LazyVim mechanism
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                qmlls = {
                    mason = false, -- installed system-wide (qt6-declarative), not via Mason
                    cmd = { "qmlls6", "-E" },
                    filetypes = { "qml", "qmljs" },
                    on_attach = function(client)
                        client.server_capabilities.semanticTokensProvider = nil
                    end,
                },
            },
        },
    },

    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            vim.list_extend(opts.ensure_installed, { "qmljs" })
        end,
    },

    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                qml = { "qmlformat" },
            },
            formatters = {
                qmlformat = {
                    command = "qmlformat",
                    args = { "--inplace", "$FILENAME" },
                    stdin = false,
                },
            },
        },
    },
}
