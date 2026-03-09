return {
    -- File type icons (required by barbar and lualine)
    { "nvim-tree/nvim-web-devicons", lazy = true },

    -- Tab bar
    {
        "romgrk/barbar.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        init = function()
            -- Must be set before barbar loads
            vim.g.barbar_auto_setup = false
        end,
        config = function()
            require("barbar").setup({
                animation = true,
                auto_hide = true,
                tabpages = true,
                highlight_visible = true,
                highlight_alternate = false,
                icons = {
                    buffer_index = true,
                    buffer_number = false,
                    button = "❌",
                    alternate = { filetype = { enable = false } },
                },
            })

            local map = vim.api.nvim_set_keymap
            local opts = { noremap = true, silent = true }

            map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", opts)
            map("n", "<A-.>", "<Cmd>BufferNext<CR>", opts)
            map("n", "<A-<>", "<Cmd>BufferMovePrevious<CR>", opts)
            map("n", "<A->>", "<Cmd>BufferMoveNext<CR>", opts)

            map("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", opts)
            map("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", opts)
            map("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", opts)
            map("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", opts)
            map("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", opts)
            map("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", opts)
            map("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", opts)
            map("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", opts)
            map("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", opts)
            map("n", "<A-0>", "<Cmd>BufferLast<CR>", opts)

            map("n", "<A-p>", "<Cmd>BufferPin<CR>", opts)
            map("n", "<A-c>", "<Cmd>BufferClose<CR>", opts)
        end,
    },

    -- Status line (replaces vim-airline)
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local palette = require("catppuccin.palettes").get_palette()

            local bubbles_theme = {
                normal = {
                    a = { fg = palette.base, bg = palette.mauve },
                    b = { fg = palette.text, bg = palette.surface0 },
                    c = { fg = palette.text },
                },
                insert = { a = { fg = palette.base, bg = palette.blue } },
                visual = { a = { fg = palette.base, bg = palette.teal } },
                replace = { a = { fg = palette.base, bg = palette.red } },
                inactive = {
                    a = { fg = palette.text, bg = palette.base },
                    b = { fg = palette.text, bg = palette.base },
                    c = { fg = palette.text },
                },
            }

            require("lualine").setup({
                options = {
                    theme = bubbles_theme,
                    component_separators = " | ",
                    section_separators = { left = "", right = "" },
                    globalstatus = true,
                },
                sections = {
                    lualine_a = {
                        { "mode", separator = { left = "" }, right_padding = 2 },
                    },
                    lualine_b = {
                        {
                            "filetype",
                            icon_only = true,
                            separator = "",
                            padding = { left = 1, right = 0 },
                        },
                        { "filename", path = 1 },
                        "branch",
                        "diff",
                    },
                    lualine_c = { "%=" },
                    lualine_x = {},
                    lualine_y = { "encoding", "diagnostics", "progress" },
                    lualine_z = {
                        { "location", separator = { right = "" }, left_padding = 2 },
                    },
                },
                inactive_sections = {
                    lualine_a = { "filename" },
                    lualine_b = {},
                    lualine_c = {},
                    lualine_x = {},
                    lualine_y = {},
                    lualine_z = { "location" },
                },
            })
        end,
    },
}
