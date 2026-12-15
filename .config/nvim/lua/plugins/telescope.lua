return {
    src = 'nvim-telescope/telescope.nvim',
    name = 'telescope',
    dependencies = {'nvim-lua/plenary.nvim'},
    setup = function(_)
        local ok, builtin = pcall(require, 'telescope.builtin')
        if not ok then
            return
        end
        if os.getenv('SESSION_NAME') == 'config' then
            vim.keymap.set(
                'n',
                '<Leader>c',
                function() builtin.find_files({
                    find_command = {'ls'},
                    })
                end
            )
        end
        vim.keymap.set('n', '<Leader>g', function() builtin.live_grep() end)
        vim.keymap.set('n', '<Leader>f', function() builtin.find_files() end)
        vim.keymap.set('n', '<Leader>b', function() builtin.buffers() end)
        vim.keymap.set('n', '<Leader>p', function() builtin.planets() end)
        --[[vim.api.nvim_create_user_command(
            -- TODO: use nvims builtin diffmode with telescope?
            'Diff',
            function ()
                local file1 = vim.api.nvim_buf_get_name(0)
                local prev_win = vim.api.nvim_get_current_win()
                builtin.find_files {
                    attach_mappings = function(_, map)
                        map('i', '<CR>',
                            function ()
                                local action_state = require "telescope.actions.state"
                                local entry = action_state.get_selected_entry()
                                local ret = vim.system({'diff', '--color=always', file1, entry[1]}):wait()

                                local lines = {}
                                for value_line in string.gmatch(ret.stdout, "[^\n]+") do
                                    table.insert(lines, value_line)
                                end
                                local buf = vim.api.nvim_create_buf(true, true)
                                vim.api.nvim_buf_set_lines(buf, 0, 0, false, lines)
                                --vim.api.nvim_win_close(0, false)
                                vim.api.nvim_open_tabpage(buf, true, {after = 0})
                                local _ = vim.api.nvim_open_win(
                                    buf
                                    , true
                                    , {
                                        win = prev_win,
                                        split = 'right'
                                    }
                                )
                            end
                        )
                        return true
                    end
                }
            end,
            {}
        )--]]
        vim.api.nvim_create_user_command(
            'Buffers',
            function ()
                builtin.buffers()
            end,
            {}
        )
        vim.api.nvim_create_user_command(
            'Grep',
            function ()
                builtin.live_grep()
            end,
            {}
        )
        vim.api.nvim_create_user_command(
            'Files',
            function ()
                builtin.find_files()
            end,
            {}
        )
    end,
    opts = {
        defaults = {
            preview = {
                treesitter = false,
            },
        },
    },
}
