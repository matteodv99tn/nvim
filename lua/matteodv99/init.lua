require("matteodv99.settings")
require("matteodv99.remap")

-- Load plugins via lazy.nvim
require("lazy").setup("matteodv99.plugins", {
    change_detection = { notify = false },
})

-- Remove trailing whitespace on save (skip tex/bib files)
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function()
        local ft = vim.bo.filetype
        if ft == "tex" or ft == "plaintex" or ft == "bib" then
            return
        end
        local pos = vim.api.nvim_win_get_cursor(0)
        vim.cmd([[%s/\s\+$//e]])
        vim.api.nvim_win_set_cursor(0, pos)
    end,
})

-- Enable automatic start of markdown previewer
vim.g.mkdp_auto_start = 1
