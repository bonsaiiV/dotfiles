local packages = {
    {
        src = 'lukas-reineke/indent-blankline.nvim',
        name = 'ibl',
        setup = function(ibl)
            local tty = vim.fn.getenv 'TERM' == 'linux'
            ibl.setup({
                indent = { char = tty and '|' or nil },
                scope = {
                    include = {
                        node_type ={
                            lua = { 'table_constructor' },
                        },
                    },
                }
            })
        end,
    },
    {
        src = 'nvim-treesitter/nvim-treesitter',
        name = 'nvim-treesitter',
        setup = function(treesitter)
            --treesitter.install({'kotlin'})
        end,
    },
    {
        src = 'stevearc/oil.nvim',
        name = 'oil',
        setup = function(oil)
            oil.setup()
        end,
    }
}
table.insert(packages, require 'plugins/telescope')

for _, package in ipairs(packages) do
    if package.dependencies then
        for _, dep in ipairs(package.dependencies) do
            vim.pack.add({'https://github.com/' .. dep})
        end
    end
    if package.src then
        package.src = 'https://github.com/' .. package.src
        vim.pack.add({package})
    end
    if package.setup then
        local name
        if package.name then
            name = package.name
        else
            name = string.match(package.src, '[^/]+$')
        end
        name, _ = string.gsub(name, ".nvim", "")
        local ok, pack = pcall(require, name)
        if not ok then return end
        package.setup(pack)
    end
end
