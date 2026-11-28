local format_utils = require("lib.format_utils")

local prettier = { "prettierd", "prettier", stop_after_first = true }
local biome = { "biome", "biome-organize-imports", stop_after_first = false }

---Languages that can be formatted by either prettier or biome
local web_languages = {
    "graphql",
    "html",
    "javascript",
    "javascriptreact",
    "json",
    "jsonc",
    "markdown",
    "typescript",
    "typescriptreact",
    "vue",
}

---Pick the formatter based on the buffer's project config, preferring prettier
---@param bufnr integer
---@return table
local function web_formatter(bufnr)
    return format_utils.has_prettier_config(bufnr) and prettier or biome
end

---@type table<string, conform.FiletypeFormatter>
local formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_fix", "ruff_format" },
    rust = { "rustfmt" },
    sh = { "shfmt" },
}

for _, filetype in ipairs(web_languages) do
    formatters_by_ft[filetype] = web_formatter
end

return {
    "stevearc/conform.nvim",
    ---@module 'conform'
    ---@type conform.setupOpts
    opts = {
        log_level = vim.log.levels.DEBUG,
        formatters = {
            prettierd = {
                -- Should be a function so it executes with the correct context
                env = function()
                    return {
                        PRETTIERD_DEFAULT_CONFIG = format_utils.store.prettier,
                    }
                end,
            },
            biome = {
                -- Should be a function so it executes with the correct context
                env = function(_, ctx)
                    -- NOTE: setting BIOME_CONFIG_PATH causes errors if the project has a biome config
                    if format_utils.has_biome_config(ctx.buf) then
                        return {}
                    end

                    return {
                        BIOME_CONFIG_PATH = format_utils.store.biome,
                    }
                end,
            },
        },
        formatters_by_ft = formatters_by_ft,
        format_on_save = function()
            if not Config.auto_format then
                vim.notify("autoformat is disabled", vim.log.levels.INFO)
                return
            end

            -- do not format if the file has not been modified before
            if not vim.bo.modifiable or not vim.bo.modified then
                return
            end

            return { timeout_ms = 500, lsp_format = "fallback" }
        end,
        init = function()
            -- If you want the formatexpr, here is the place to set it
            vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
        end,
    },
}
