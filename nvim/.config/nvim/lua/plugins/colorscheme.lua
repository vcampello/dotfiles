local M = {}

function M.monokai()
    return {
        "loctvl842/monokai-pro.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("monokai-pro").setup({
                transparent_background = true,

                override = function()
                    -- clear some background colours
                    return {
                        NormalFloat = { bg = "" },
                        Pmenu = { bg = "" },
                        PmenuBorder = { bg = "" },
                        BlinkCmpMenu = { bg = "" },
                        SpellBad = { fg = "" },
                        PmenuSel = { fg = "" },
                        ["@lsp.type.variable"] = { fg = "#ffbf00" },
                    }
                end,
            })
            vim.cmd.colorscheme("monokai-pro-ristretto")
        end,
    }
end

function M.kintsugi()
    return {
        "metalelf0/kintsugi-nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("kintsugi").setup({
                variant = "flared", -- "dark" | "flared"
                transparent = true,
                bold_keywords = true,
            })
            vim.cmd.colorscheme("kintsugi-flared") -- or "kintsugi-flared"
        end,
    }
end

function M.rosepine()
    return {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            require("rose-pine").setup({
                variant = "auto",
                dark_variant = "main",
                styles = {
                    transparency = true,
                },
                palette = {
                    dawn = {
                        muted = "#534d68",
                        subtle = "#3e3852",
                        text = "#2a253f",
                        love = "#ad2f5e",
                        gold = "#9f5200",
                        rose = "#b13e3a",
                        pine = "#176487",
                        foam = "#186b7a",
                        iris = "#6c47a1",
                    },
                },
            })
            vim.cmd.colorscheme("rose-pine")
        end,
    }
end

return M.rosepine()
