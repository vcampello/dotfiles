local M = {}

function M.setup()
    vim.o.termguicolors = true
    vim.cmd.colorscheme("catppuccin")
end

return M
