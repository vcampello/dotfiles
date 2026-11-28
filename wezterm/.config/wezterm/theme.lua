local M = {}

M.schemes = {
    dark = "Catppuccin Mocha",
    light = "Catppuccin Latte",
}

M.backgrounds = {
    dark = "#1e1e2e",
    light = "#eff1f5",
}

---@param is_dark boolean
---@return string
function M.get_scheme(is_dark)
    return is_dark and M.schemes.dark or M.schemes.light
end

---@param is_dark boolean
---@return string
function M.get_background(is_dark)
    return is_dark and M.backgrounds.dark or M.backgrounds.light
end

return M
