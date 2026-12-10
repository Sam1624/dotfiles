return {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
        opts.servers = opts.servers or {}
        opts.servers.clangd = opts.servers.clangd or {}
        local clangd = opts.servers.clangd

        clangd.cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders=true",
            "--fallback-style=llvm",
            "--log=error",
        }

        if clangd.capabilities then
            clangd.capabilities.offsetEncoding = nil
        end
    end,
}
