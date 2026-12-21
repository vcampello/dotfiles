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
            require("catppuccin").setup({ transparent_background = true })
            vim.cmd.colorscheme("catppuccin-nvim")
        end,
    },
}
