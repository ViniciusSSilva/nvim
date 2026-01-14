return {
    {
        'numToStr/Comment.nvim',
        lazy = false,
        event = 'VimEnter',
        opts = {},
    },
    {
        'folke/todo-comments.nvim',
        lazy = true,
        event = 'VimEnter',
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = { signs = false },
    },
}
