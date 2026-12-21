-- wezterm api
local wez = require("wezterm")
local config = wez.config_builder()

local target = wez.target_triple

--------------------------------------------------------------------------------
--- OS specific config
--------------------------------------------------------------------------------
if target:find("darwin") then
    config.font_size = 14
    config.default_prog = { "/opt/homebrew/bin/fish", "-l" }
    -- prevent post suspend crash on MacOS
    -- https://github.com/wezterm/wezterm/issues/7291
    config.front_end = "WebGpu"
elseif target:find("linux") then
    config.font_size = 11
    config.window_decorations = "RESIZE"
    config.enable_wayland = false -- fix windows decoration issues on wayland
elseif target:find("windows") then
    config.font_size = 10
    config.default_domain = "WSL:Ubuntu"
else
    config.font_size = 10.5
end

--------------------------------------------------------------------------------
--- font rendering
--------------------------------------------------------------------------------
-- Disable as the pop-up comes up way too often
config.warn_about_missing_glyphs = false
config.font = wez.font("IoskeleyMono Nerd Font", { stretch = "SemiCondensed" })
-- nudge strike-through up; undercurl is handled by zellij, which overrides TERM
-- in its panes anyway
config.strikethrough_position = "0.6cell"
-- disable ligatures
config.harfbuzz_features = { "calt=0" }

--------------------------------------------------------------------------------
--- window decoration
--------------------------------------------------------------------------------
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.hide_tab_bar_if_only_one_tab = true
config.tab_max_width = 60
config.window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
}

--------------------------------------------------------------------------------
--- misc
--------------------------------------------------------------------------------
config.audible_bell = "Disabled"

--------------------------------------------------------------------------------
--- theming
--------------------------------------------------------------------------------
local dark_scheme = "Catppuccin Mocha"
local light_scheme = "Catppuccin Latte"
local dark_background = "#1e1e2e"

local appearance = (wez.gui and wez.gui.get_appearance()) or "Dark"
local always_dark = true
local is_dark = appearance:find("Dark") ~= nil or always_dark

config.color_scheme = is_dark and dark_scheme or light_scheme
-- Can be overridden by editors and other applications
config.default_cursor_style = "BlinkingBlock"

-- TODO: add a shortcut to toggle the background
local background = {
    {
        source = {
            -- File = wez.config_dir .. "/wallpapers/dark-souls-ii-17.jpg",
            -- File = wez.config_dir .. "/wallpapers/sunset-sakura-tree.jpg",
            File = wez.config_dir .. "/wallpapers/cosmic-horror.jpg",
        },
        hsb = { hue = 1, saturation = 2.0, brightness = 0.4 },
    },
    {
        source = {
            Color = dark_background,
        },
        width = "100%",
        height = "100%",
        opacity = 0.80,
        hsb = { hue = 1.0, saturation = 1.0, brightness = 0.3 },
    },
}

-- the light theme uses a solid background instead of the dark wallpaper
if is_dark then
    config.background = background
end

--------------------------------------------------------------------------------
--- mouse bindings
--------------------------------------------------------------------------------
config.mouse_bindings = {
    -- Copy on release, but do not open links on a plain click
    {
        event = { Up = { streak = 1, button = "Left" } },
        mods = "NONE",
        action = wez.action.CompleteSelection("ClipboardAndPrimarySelection"),
    },
    -- Ctrl-click will open the link under the mouse cursor
    {
        event = { Up = { streak = 1, button = "Left" } },
        mods = "CTRL",
        action = wez.action.OpenLinkAtMouseCursor,
    },
    -- Disable the Ctrl-click down event to stop programs from seeing it when a URL is clicked
    {
        event = { Down = { streak = 1, button = "Left" } },
        mods = "CTRL",
        action = wez.action.Nop,
    },
}

return config
