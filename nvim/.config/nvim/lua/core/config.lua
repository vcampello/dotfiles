---@class ShadaAutoClean
---@field enabled boolean
---@field max_age_in_days integer

---@class Config
---@field auto_format boolean
---@field auto_clean_shada ShadaAutoClean

---Custom settings shared across the config
---@type Config
_G.Config = {
    auto_format = true,
    auto_clean_shada = {
        enabled = true,
        max_age_in_days = 30,
    },
}
