return {
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000, -- load colorscheme before everything else
        config = function()
            require("catppuccin").setup({
                flavour = "mocha",
                background = {
                    light = "latte",
                    dark = "mocha",
                },
                transparent_background = true,
                show_end_of_buffer = false,
                term_colors = false,
                dim_inactive = {
                    enabled = false,
                    shade = "dark",
                    percentage = 0.15,
                },
                no_italic = true,
                no_bold = false,
                styles = {
                    comments = {},
                    conditionals = {},
                    loops = {},
                    functions = {},
                    keywords = {},
                    strings = {},
                    variables = {},
                    numbers = {},
                    booleans = {},
                    properties = {},
                    types = {},
                    operators = {},
                },
                color_overrides = {},
                custom_highlights = {},
                integrations = {
                    cmp = true,
                    gitsigns = true,
                    nvimtree = true,
                    telescope = true,
                    notify = false,
                    mini = false,
                },
            })
            vim.opt.background = "dark"
            vim.cmd.colorscheme("catppuccin")
        end,
    },
    {
        -- rose-pine is kept as an available alternative; comment in to use
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
    },
}
