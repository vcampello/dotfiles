local core_group = vim.api.nvim_create_augroup("core", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    group = core_group,
    callback = function()
        vim.hl.on_yank()
    end,
})

vim.api.nvim_create_autocmd("BufRead", {
    desc = "format large json files to prevent freezing neovim",
    group = core_group,
    pattern = "*.json",
    callback = function(ev)
        local max_filesize_in_bytes = 100 * 1024 -- 100 KB
        local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(ev.buf))

        if not stats or stats.size <= max_filesize_in_bytes then
            return
        end

        if not vim.bo[ev.buf].modifiable then
            return
        end

        -- stop it here if jq is missing before retrieving the line content
        if vim.fn.executable("jq") == 0 then
            vim.notify("jq not found to format large JSON file", vim.log.levels.WARN)
            return
        end

        if #vim.api.nvim_get_current_line() <= 300 then
            return
        end

        local lines = vim.api.nvim_buf_get_lines(ev.buf, 0, -1, false)
        local output = vim.fn.systemlist({ "jq", "." }, lines)

        -- systemlist returns stderr on failure and no output for empty input.
        -- Never replace the buffer in either case.
        if vim.v.shell_error ~= 0 or #output == 0 then
            vim.notify("jq could not format large JSON file", vim.log.levels.WARN)
            return
        end

        vim.api.nvim_buf_set_lines(ev.buf, 0, -1, false, output)
        vim.notify("Large JSON file formatted", vim.log.levels.INFO)
    end,
})
