-- Installed by lazy.nvim; keep plugin development in its installed checkout.
return {
    'sin1111yi/terms.nvim',
    cmd = 'Terms',
    dependencies = { 'MunifTanjim/nui.nvim', 'folke/snacks.nvim' },
    opts = {
        -- shell = { 'pwsh.exe', '-NoLogo' }, -- nil: detect the OS default
        picker = 'auto',
        keys = {
            -- Terminal-local mappings: a key, a list of keys, or false to disable.
            n = { hide = { '<C-h>', 'q' }, next = 'tn', prev = 'tp' },
            t = { hide = '<C-h>', normal = 'jk' },
        },
        manager = {
            keys = {
                down = { 'j', '<Down>' }, up = { 'k', '<Up>' }, close = { 'q', '<Esc>' },
                open = '<CR>', new = 'a', rename = 'r', details = 'i', terminate = 'd',
                restart = 's', confirm = 'y', cancel = 'n',
            },
        },
       picker_keys = {
            cancel = '<Esc>', new = '<C-a>', rename = '<C-r>', terminate = '<C-x>', restart = '<C-s>',
        },
        window = {
            width = 0.80,
            height = 0.65,
            backdrop = { enabled = true, blend = 40 },
        },
    },
}
