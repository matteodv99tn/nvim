return {
    {
        "L3MON4D3/LuaSnip",
        build = "make install_jsregexp",
        config = function()
            local luasnip = require("luasnip")

            luasnip.config.set_config({
                enable_autosnippets = true,
                update_events = "TextChanged,TextChangedI",
            })

            -- Load snippets from the LuaSnip/ directory
            require("luasnip.loaders.from_lua").load({
                paths = vim.fn.stdpath("config") .. "/LuaSnip/",
            })

            -- Jump keymaps (Tab / Shift-Tab in insert and select mode)
            vim.cmd([[
                imap <silent><expr> <C-Space> luasnip#expand_or_jumpable() ? '<Plug>luasnip-expand-or-jump' : '<C-Space>'
                imap <silent><expr> <Tab>   luasnip#jumpable(1)  ? '<Plug>luasnip-jump-next' : '<Tab>'
                smap <silent><expr> <Tab>   luasnip#jumpable(1)  ? '<Plug>luasnip-jump-next' : '<Tab>'
                imap <silent><expr> <S-Tab> luasnip#jumpable(-1) ? '<Plug>luasnip-jump-prev' : '<S-Tab>'
                smap <silent><expr> <S-Tab> luasnip#jumpable(-1) ? '<Plug>luasnip-jump-prev' : '<S-Tab>'
            ]])
        end,
    },
}
