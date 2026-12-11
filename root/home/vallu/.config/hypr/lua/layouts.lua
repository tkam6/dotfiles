---@module 'hl'

---------------
--- LAYOUTS ---
---------------
hl.config({
    -- DWINDLE LAYOUT
    dwindle = {
        preserve_split = true, -- You probably want this
    },

    -- MASTER LAYOUT
    master = {
        new_status = "master",
        orientation = "right",
        new_on_top = true,
        new_on_active = "none",
        focus_master_on_close = true,
    },

    -- SCROLLING LAYOUT
    scrolling = {
        fullscreen_on_one_column = false,
        column_width = 0.6,
        follow_min_visible = 0.0,
        direction = "right",
    },
})
