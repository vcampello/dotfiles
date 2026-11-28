local M = {}

M.COLORS = {
    amber = "#ffbf00",
    dark_blue = "#104060",
    gray = "#232323",
    black = "#000000",
    white = "#ffffff",
    purple = "#810CA8",
    red = "#750E21",
    bloodOrange = "#ff4300",
    -- rosepine = "#211b29",
    rosepine = "#191724",
    nordic_black = "#191D24",
    nordic_gray1 = "#2E3440",
    nordic_fg_bright = "#D8DEE9",
    eldritch_bg = "#212337",
    brown = "#2D1801",
}

M.schemes = {
    dark = "Catppuccin Mocha",
    light = "Catppuccin Latte",
}

M.backgrounds = {
    dark = "#1e1e2e",
    light = "#eff1f5",
}

-- TODO: create palette
M.palette = {
    status_bar = {
        bg = M.COLORS.nordic_black,
    },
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
