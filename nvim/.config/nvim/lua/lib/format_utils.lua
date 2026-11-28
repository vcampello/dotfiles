local M = {}

local conf_path = vim.fn.stdpath("config")

---List of prettier configurations
M.store = {
    prettier = tostring(vim.fn.expand(conf_path .. "/other-configs/prettierrc.json")),
    biome = tostring(vim.fn.expand(conf_path .. "/other-configs/biome.jsonc")),
}

---Validate known prettier configurations
function M.validate_config_store()
    vim.notify("Validating formatter config store...", vim.log.levels.INFO)

    for key, value in pairs(M.store) do
        local status = vim.fn.filereadable(value) and "valid" or "invalid"
        vim.notify(string.format("- [%s] %s: %s", status, key, value), vim.log.levels.INFO)
    end
end

---Files that indicate a prettier config in a project
local prettier_config_names = {
    ".prettierrc",
    ".prettierrc.json",
    ".prettierrc.json5",
    ".prettierrc.yaml",
    ".prettierrc.yml",
    ".prettierrc.toml",
    ".prettierrc.js",
    ".prettierrc.cjs",
    ".prettierrc.mjs",
    ".prettierrc.ts",
    "prettier.config.js",
    "prettier.config.cjs",
    "prettier.config.mjs",
    "prettier.config.ts",
}

---Files that indicate a biome config in a project
local biome_config_names = {
    "biome.json",
    "biome.jsonc",
}

---Find the nearest project-level config file, starting at the buffer's directory
---@param bufnr integer
---@param names string[]
---@return string|nil
local function find_config(bufnr, names)
    local bufname = vim.api.nvim_buf_get_name(bufnr)
    local start = bufname ~= "" and vim.fs.dirname(bufname) or vim.fn.getcwd()

    -- vim.fs.find cannot traverse upwards from a relative path
    start = vim.fn.fnamemodify(start, ":p")

    return vim.fs.find(names, { path = start, upward = true, type = "file" })[1]
end

---Check if the buffer's project has a prettier config
---@param bufnr? integer
---@return boolean
function M.has_prettier_config(bufnr)
    return find_config(bufnr or 0, prettier_config_names) ~= nil
end

---Check if the buffer's project has a biome config
---@param bufnr? integer
---@return boolean
function M.has_biome_config(bufnr)
    return find_config(bufnr or 0, biome_config_names) ~= nil
end

return M
