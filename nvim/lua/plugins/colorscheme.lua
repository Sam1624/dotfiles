return {
    {
        "T-b-t-nchos/Aquavium.nvim",
        lazy = false,
        priority = 1000,
        opts = { bold = true, italic = true, transparent = true },
        config = function(_, opts)
            require("Aquavium").setup(opts)
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = { colorscheme = "Aquavium" },
    },
}
