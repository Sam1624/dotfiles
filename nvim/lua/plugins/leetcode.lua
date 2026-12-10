return {
    "kawre/leetcode.nvim",
    build = ":TSUpdate html",
    cmd = "Leet",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-telescope/telescope.nvim",
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    keys = {
        { "<leader>ll", "<cmd>Leet<cr>", desc = "Open LeetCode" },
    },
    opts = {
        lang = "cpp",
        cache = { update_last_run_stats = true },
    },
}
