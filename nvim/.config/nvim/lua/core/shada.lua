local M = {}

---Fallback when Config is not available
local DEFAULT_MAX_AGE_DAYS = 30

---@return integer
local function configured_max_age()
    local config = _G.Config and _G.Config.auto_clean_shada
    return config and config.max_age_in_days or DEFAULT_MAX_AGE_DAYS
end

---@return string
local function shada_dir()
    local shadafile = vim.o.shadafile
    if shadafile == "" then
        return vim.fs.joinpath(vim.fn.stdpath("data"), "myshada")
    end

    return vim.fs.dirname(shadafile)
end

---Delete stale shada files. The current shada file is always kept.
---@param max_age_days? integer
---@return string[] deleted
function M.clean(max_age_days)
    max_age_days = max_age_days or configured_max_age()

    local dir = shada_dir()
    local cutoff = os.time() - max_age_days * 24 * 60 * 60
    local current = vim.fs.normalize(vim.o.shadafile)
    local deleted = {}

    for name, kind in vim.fs.dir(dir) do
        if kind == "file" and name:match("%.shada$") then
            local path = vim.fs.joinpath(dir, name)
            local stat = vim.uv.fs_stat(path)

            if stat and stat.mtime.sec < cutoff and vim.fs.normalize(path) ~= current and vim.uv.fs_unlink(path) then
                deleted[#deleted + 1] = path
            end
        end
    end

    return deleted
end

---@param deleted string[]
---@param max_age_days integer
local function notify(deleted, max_age_days)
    if #deleted == 0 then
        return
    end

    vim.notify(
        string.format("Cleaned %d shada file(s) older than %d days", #deleted, max_age_days),
        vim.log.levels.INFO
    )
end

function M.setup()
    vim.api.nvim_create_user_command("ShadaClean", function(opts)
        local max_age_days = tonumber(opts.args) or configured_max_age()
        local deleted = M.clean(max_age_days)

        if #deleted == 0 then
            vim.notify(string.format("No shada files older than %d days", max_age_days), vim.log.levels.INFO)
            return
        end

        notify(deleted, max_age_days)
    end, {
        desc = "Delete stale per-directory shada files",
        nargs = "?",
    })

    local shada_config = _G.Config and _G.Config.auto_clean_shada
    if not shada_config or not shada_config.enabled then
        return
    end

    local max_age_days = configured_max_age()
    vim.api.nvim_create_autocmd("VimEnter", {
        once = true,
        callback = function()
            notify(M.clean(max_age_days), max_age_days)
        end,
    })
end

return M
