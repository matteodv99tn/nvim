return {
    -- Mason: LSP server installer
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        config = function()
            require("mason").setup()
        end,
    },

    -- Bridge between mason and lspconfig (only used for ensure_installed)
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "williamboman/mason.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = { "clangd", "pyright" },
            })
        end,
    },

    -- Completion engine and sources
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-nvim-lua",
            "L3MON4D3/LuaSnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = {
                    ["<C-k>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
                    ["<C-j>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
                    ["<C-l>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-y>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-space>"] = cmp.mapping.complete(),
                    ["<C-u>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-d>"] = cmp.mapping.scroll_docs(4),
                    -- LuaSnip jumps via cmp
                    ["<C-Tab>"] = cmp.mapping(function(fallback)
                        if luasnip.jumpable(1) then luasnip.jump(1)
                        else fallback() end
                    end, { "i", "s" }),
                    ["<C-S-Tab>"] = cmp.mapping(function(fallback)
                        if luasnip.jumpable(-1) then luasnip.jump(-1)
                        else fallback() end
                    end, { "i", "s" }),
                    -- Keep Tab/CR free
                    ["<Tab>"] = cmp.config.disable,
                    ["<S-Tab>"] = cmp.config.disable,
                    ["<CR>"] = cmp.config.disable,
                },
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "nvim_lua" },
                }, {
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- nvim-lspconfig: only needed as a shim so mason-lspconfig can resolve
    -- server names; actual server config uses the native vim.lsp.config API
    -- (nvim 0.11+).
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Shared on_attach: keymaps applied whenever an LSP attaches
            local on_attach = function(_, bufnr)
                local opts = { buffer = bufnr, remap = false }
                vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts)
                vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts)
                vim.keymap.set("n", "<leader>gr", vim.lsp.buf.type_definition, opts)
                vim.keymap.set("n", "K",           vim.lsp.buf.hover, opts)
                vim.keymap.set("n", "J",           vim.lsp.buf.signature_help, opts)
                vim.keymap.set("n", "<C-h>",       vim.lsp.buf.signature_help, opts)
                vim.keymap.set("i", "<C-h>",       vim.lsp.buf.signature_help, opts)
                vim.keymap.set("n", "<leader>h",   vim.lsp.buf.signature_help, opts)
                vim.keymap.set("n", "<leader>sr",  vim.lsp.buf.references, opts)
                vim.keymap.set("n", "<leader>vr",  vim.lsp.buf.rename, opts)
                vim.keymap.set("n", "<F3>",        vim.lsp.buf.format, opts)
                vim.keymap.set("n", "<leader>ca",  vim.lsp.buf.code_action, opts)
                vim.keymap.set("n", "<leader>dn",  vim.diagnostic.goto_next, opts)
                vim.keymap.set("n", "<leader>dp",  vim.diagnostic.goto_prev, opts)
                vim.keymap.set("n", "<leader>ds",  vim.diagnostic.open_float, opts)
            end

            -- clangd (C/C++)
            vim.lsp.config("clangd", {
                cmd = { "clangd", "--offset-encoding=utf-16" },
                capabilities = capabilities,
                on_attach = on_attach,
            })

            -- pyright (Python)
            vim.lsp.config("pyright", {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    python = {
                        analysis = {
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "workspace",
                        },
                    },
                },
            })

            -- lemminx (XML) — disable formatting, handled externally
            vim.lsp.config("lemminx", {
                capabilities = capabilities,
                on_attach = function(client, bufnr)
                    client.server_capabilities.documentFormattingProvider = false
                    client.server_capabilities.documentRangeFormattingProvider = false
                    on_attach(client, bufnr)
                end,
            })

            vim.lsp.enable({ "clangd", "pyright", "lemminx" })
        end,
    },
}
