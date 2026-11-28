local M = {}

---@enum target
M.TARGET = {
    darwin_aarchx64 = "aarch64-apple-darwin",
    darwin_x86_64 = "x86_64-apple-darwin",
    linux_x86_64 = "x86_64-unknown-linux-gnu",
    win_x86_64 = "x86_64-pc-windows-msvc",
}

---Check wezterm macos target triple
---@param target any
---@return boolean
function M.is_macos(target)
    return target == M.TARGET.darwin_aarchx64 or target == M.TARGET.darwin_x86_64
end

---Check wezterm linux target triple
---@param target any
---@return boolean
function M.is_linux(target)
    return target == M.TARGET.linux_x86_64
end

---Check wezterm windows target triple
---@param target any
---@return boolean
function M.is_windows(target)
    return target == M.TARGET.win_x86_64
end

return M
