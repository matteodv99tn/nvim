return {
    -- Undo history visualiser
    {
        "mbbill/undotree",
        keys = { { "<leader>u", vim.cmd.UndotreeToggle, desc = "Toggle undotree" } },
    },

    -- File marks / quick navigation
    {
        "theprimeagen/harpoon",
        config = function()
            local mark = require("harpoon.mark")
            local ui = require("harpoon.ui")

            vim.keymap.set("n", "<leader>a", mark.add_file)
            vim.keymap.set("n", "<C-e>", ui.toggle_quick_menu)

            vim.keymap.set("n", "<A-a>", function() ui.nav_file(1) end)
            vim.keymap.set("n", "<A-s>", function() ui.nav_file(2) end)
            vim.keymap.set("n", "<A-d>", function() ui.nav_file(3) end)
            vim.keymap.set("n", "<A-f>", function() ui.nav_file(4) end)
            vim.keymap.set("n", "<A-g>", function() ui.nav_file(5) end)
        end,
    },

    -- Git integration
    {
        "tpope/vim-fugitive",
        config = function()
            vim.keymap.set("n", "<leader>gs", vim.cmd.Git)
        end,
    },

    -- Key binding hints
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        config = function()
            require("which-key").setup()
        end,
    },

    -- Code formatting
    { "sbdchd/neoformat" },

    -- Figlet / comment banners (requires figlet binary)
    {
        "pavanbhat1999/figlet.nvim",
        dependencies = { "numToStr/Comment.nvim" },
    },

    -- LSP signature hint in insert mode
    {
        "ray-x/lsp_signature.nvim",
        event = "LspAttach",
        config = function()
            require("lsp_signature").setup({
                bind = true,
                floating_window = false,
                floating_window_above_cur_line = false,
                handler_opts = { border = "rounded" },
                hint_prefix = " ",
            })
        end,
    },

    -- Documentation generation (numpy / doxygen javadoc)
    {
        "kkoomen/vim-doge",
        build = ":call doge#install()",
        config = function()
            vim.g.doge_doc_standard_python = "numpy"
            vim.g.doge_doc_standard_cpp = "doxygen_javadoc"
            vim.g.doge_comment_interactive = true
            vim.g.doge_python_settings = {
                single_quotes = false,
                omit_redundant_param_types = false,
            }
        end,
    },

    -- LaTeX
    {
        "lervag/vimtex",
        lazy = false, -- vimtex must not be lazy-loaded
        init = function()
            -- vimtex settings are best set in init (before plugin loads)
            vim.g.vimtex_view_method = "zathura"
            vim.g.vimtex_compiler_method = "latexmk"
        end,
    },

    -- Markdown preview (requires Node/npm)
    {
        "iamcco/markdown-preview.nvim",
        build = "cd app && npm install",
        ft = { "markdown" },
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
        end,
    },
}
