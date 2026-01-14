return {
    {
        'stevearc/conform.nvim',
        lazy = false,
        keys = {
            {
                '<leader>f',
                function()
                    require('conform').format { async = true, lsp_fallback = true }
                end,
                mode = '',
                desc = '[F]ormat buffer',
            },
        },
        ---@module 'conform'
        ---@type conform.setupOpts
        opts = {
            notify_on_error = true,
            -- format_on_save = function(bufnr)
            --     -- Disable "format_on_save lsp_fallback" for languages that don't
            --     -- have a well standardized coding style. You can add additional
            --     -- languages here or re-enable it for the disabled ones.
            --     local disable_filetypes = { c = true, cpp = true, html = true }
            --     return {
            --         timeout_ms = 500,
            --         lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],
            --     }
            -- end,
            format_on_save = nil,
            formatters_by_ft = {
                lua = { 'stylua' },
                javascript = { 'biome-check' },
                typescript = { 'biome-check' },
                javascriptreact = { 'biome-check' },
                typescriptreact = { 'biome-check' },
                svelte = { 'prettier' },
                css = { 'biome-check' },
                html = { 'prettier' },
                json = { 'biome-check' },
                yaml = { 'prettier' },
                markdown = { 'prettier' },
                graphql = { 'biome-check' },
                htmldjango = { 'prettier' },
                php = { 'pint', 'php_cs_fixer', stop_after_first = true },
                -- Conform can also run multiple formatters sequentially
                -- python = { "isort", "black" },
                --
                -- You can use 'stop_after_first' to run the first available formatter from the list
                -- javascript = { "prettierd", "prettier", stop_after_first = true },
            },
        },
    },
    {
        'lukas-reineke/indent-blankline.nvim',
        lazy = false,
        main = 'ibl',
        opts = {},
    },
    {
        -- Better Around/Inside textobjects
        --  - va)  - [V]isually select [A]round [)]paren
        --  - yinq - [Y]ank [I]nside [N]ext [']quote
        --  - ci'  - [C]hange [I]nside [']quote
        'nvim-mini/mini.ai',
        lazy = false,
        version = '*',
        opts = {
            n_lines = 500,
        },
    },
    {
        -- Add/delete/replace surroundings (brackets, quotes, etc.)
        -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
        -- - sd'   - [S]urround [D]elete [']quotes
        -- - sr)'  - [S]urround [R]eplace [)] [']
        'nvim-mini/mini.surround',
        lazy = false,
        version = '*',
        opts = {},
    },
}
