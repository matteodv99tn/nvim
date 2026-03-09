return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local install_dir = vim.fn.stdpath("data") .. "/site"
            vim.opt.runtimepath:prepend(install_dir)

            require("nvim-treesitter").setup({ install_dir = install_dir })

            -- install() is a no-op for already-installed parsers
            require("nvim-treesitter").install({ "c", "lua", "vim", "vimdoc", "cpp", "python", "markdown" })
        end,
    },
}
