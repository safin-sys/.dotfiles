hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = "rgba(33ccffee)",
            inactive_border = "rgba(595959aa)"
        },
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle"
    },

    decoration = {
        -- No rounded corners: skips rounded-corner compositing
        rounding = 0,
        rounding_power = 2,
        -- Full opacity: avoids alpha blending on every window
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = false
        },

        blur = {
            enabled = false
        },

        -- Extra effects (off by default, forced off here)
        glow = {
            enabled = false
        },
        motion_blur = {
            enabled = false
        },
        wobble = {
            enabled = false
        }
    },

    -- Disable all animations globally
    animations = {
        enabled = false
    },

    master = {
        new_status = "master"
    },

    misc = {
        -- Set to 0 or 1 to disable the anime mascot wallpapers
        force_default_wallpaper = 1,
        -- If true disables the random hyprland logo / anime girl background. :(
        disable_hyprland_logo = true
    },

    input = {
        kb_layout = "us",
        follow_mouse = 1,
        -- -1.0 - 1.0, 0 means no modification.
        sensitivity = 0,

        touchpad = {
            natural_scroll = false
        }
    },

    -- device = {
    --     name = "epic-mouse-v1",
    --     sensitivity = -0.5
    -- },

    binds = {
        workspace_back_and_forth = true
    }
})
