return {
    "CRAG666/code_runner.nvim",
    keys = {
        { "<leader>r", "<cmd>RunCode<cr>", desc = "Run Code" },
    },
    opts = {
        filetype = {
            cpp = {
                "cd $dir &&",
                "mkdir -p temp &&",
                "g++ $fileName -o temp/$fileNameWithoutExt -std=c++17 &&",
                "./temp/$fileNameWithoutExt",
            },
        },
    },
}
