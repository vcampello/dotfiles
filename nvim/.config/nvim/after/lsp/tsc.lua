return {
    --- TypeScript 7 `tsc` server settings.
    --- @see https://github.com/nvim-lspconfig/blob/master/lsp/tsc.lua
    settings = {
        ["js/ts"] = {
            inlayHints = {
                parameterNames = {
                    enabled = "all",
                    -- include hints even when the argument name matches the parameter name
                    suppressWhenArgumentMatchesName = false,
                },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = false },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
            },
        },
    },
}
