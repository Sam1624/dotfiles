-- bootstrap lazy.nvim, LazyVim and your plugins
if vim.g.neovide then
    -- Background opacity (0.0 = fully transparent, 1.0 = opaque)
    vim.g.neovide_opacity = 0.75

    -- Ask for background blur (Hyprland picks it up automatically)
    vim.g.neovide_window_blurred = true
    vim.g.neovide_scale_factor = 1.0

    local change_scale = function(delta)
        local current = vim.g.neovide_scale_factor or 1.0
        -- Clamp the scale so the font never gets tiny or huge
        vim.g.neovide_scale_factor = math.max(0.5, math.min(2.5, current + delta))
    end

    -- Increase font size: Ctrl + '=' or Ctrl + '+'
    vim.keymap.set("n", "<C-=>", function()
        change_scale(0.1)
    end)
    -- Decrease font size: Ctrl + '-'
    vim.keymap.set("n", "<C-->", function()
        change_scale(-0.1)
    end)
    -- Reset scale to 100%: Ctrl + 0
    vim.keymap.set("n", "<C-0>", function()
        vim.g.neovide_scale_factor = 1.0
    end)
end
require("config.lazy")
