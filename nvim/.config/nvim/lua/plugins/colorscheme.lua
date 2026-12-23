return {
    {
        "f-person/auto-dark-mode.nvim",
        enabled = false,
        lazy = false,
        priority = 1000,
        opts = {},
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                auto_integrations = true,
                transparent_background = true,
                float = {
                    transparent = true,
                },
                custom_highlights = function(colors)
                    return {
                        -- fix random underline near context border
                        TreesitterContextBottom = { style = {} },
                        FloatBorder = { fg = colors.blue, bg = "NONE" },
                    }
                end,
            })
            vim.cmd.colorscheme("catppuccin-nvim")
        end,
    },
}
