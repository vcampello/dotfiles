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

-- Rosé Pine palettes, kept in sync with rose-pine/neovim
M.palettes = {
    dark = {
        scheme = "rose-pine",
        background = "#191724",
        foreground = "#e0def4",
        surface = "#1f1d2e",
        overlay = "#26233a",
        muted = "#6e6a86",
        subtle = "#908caa",
        highlight_med = "#403d52",
        accent = "#f6c177",
        accent_alt = "#ebbcba",
        cursor_bg = "#e0def4",
        cursor_fg = "#191724",
    },
    light = {
        scheme = "rose-pine-dawn",
        background = "#faf4ed",
        foreground = "#2a253f",
        surface = "#fffaf3",
        overlay = "#f2e9e1",
        muted = "#534d68",
        subtle = "#3e3852",
        highlight_med = "#dfdad9",
        accent = "#9f5200",
        accent_alt = "#b13e3a",
        cursor_bg = "#575279",
        cursor_fg = "#faf4ed",
        ansi = {
            "#f2e9e1", -- black
            "#ad2f5e", -- red
            "#186b7a", -- green
            "#9f5200", -- yellow
            "#176487", -- blue
            "#6c47a1", -- magenta
            "#b13e3a", -- cyan
            "#2a253f", -- white
        },
        brights = {
            "#534d68", -- bright black
            "#ad2f5e", -- bright red
            "#186b7a", -- bright green
            "#9f5200", -- bright yellow
            "#176487", -- bright blue
            "#6c47a1", -- bright magenta
            "#b13e3a", -- bright cyan
            "#2a253f", -- bright white
        },
    },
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
    return (is_dark and M.palettes.dark or M.palettes.light).scheme
end

---@param is_dark boolean
---@return table
function M.get_palette(is_dark)
    local p = is_dark and M.palettes.dark or M.palettes.light

    return {
        background = p.background,
        foreground = p.foreground,

        ansi = p.ansi,
        brights = p.brights,

        cursor_bg = p.cursor_bg,
        cursor_fg = p.cursor_fg,
        cursor_border = p.cursor_bg,

        selection_bg = p.highlight_med,
        selection_fg = p.foreground,

        scrollbar_thumb = p.highlight_med,
        split = p.overlay,

        tab_bar = {
            background = p.background,
            active_tab = {
                bg_color = p.surface,
                fg_color = p.foreground,
                intensity = "Bold",
            },
            inactive_tab = {
                bg_color = p.background,
                fg_color = p.subtle,
            },
            inactive_tab_hover = {
                bg_color = p.overlay,
                fg_color = p.foreground,
                italic = false,
            },
            new_tab = {
                bg_color = p.background,
                fg_color = p.subtle,
            },
            new_tab_hover = {
                bg_color = p.overlay,
                fg_color = p.accent,
            },
        },

        visual_bell = p.accent,

        indexed = {
            [16] = p.accent,
            [17] = p.accent_alt,
        },
    }
end

return M
