return {
        "jiaoshijie/undotree", -- A Neovim undotree written in Lua
        keys = {
                -- Keymap to load the plugin and toggle the window
                { "<leader>u", "<cmd>lua require('undotree').toggle()<cr>", desc = "Toggle Undotree" },
        },
        opts = {
                -- Configuration options (optional)
                float_diff = true, -- Use a floating window for diff preview
                layout = "left_bottom", -- Position the main window at the left bottom
                position = "left", -- Position of the undotree window
                window = {
                        winblend = 30,
                        border = "rounded", -- Use rounded borders
                },
        },
}

