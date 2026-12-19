-- https://wiki.hypr.land/configuring/

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this
-- Create symlinks to each file, as hyprland expects them in ~/.config/hypr/
require("bind_hyprland")
require("animation_hyprland")


------------------
---- MONITORS ----
------------------
local preferred_monitor = "DP-1"
-- See https://wiki.hypr.land/configuring/core/monitors/
hl.monitor({
    output   = preferred_monitor,
    mode     = "preferred",
    position = "auto",
    scale    = "1",
    bitdepth = 10
    
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function () 
     hl.exec_cmd("noctalia")
     hl.exec_cmd("hypridle")
end)

-- Hypercursor configuration
hl.env("HYPRCURSOR_THEME", "Nordzy-hyprcursors")
hl.env("HYPRCURSOR_SIZE", "24")

-- Add this command when at home: hl.env("MOZ_WAKE_LOCK_TYPE", "WaylandIdleInhibit") and re-enable firefox for testing purposes...I like Firefox better than Brave.  Thank you AI slope Omarchy for making Cluade/people figure out your shit ass system!!
hl.env("MOZ_WAKE_LOCK_TYPE", "WaylandIdleInhibit")

-----------------------
---- LOOK AND FEEL ----
-----------------------
local noctalia = require("noctalia")
noctalia.apply_theme()
-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {active_border = noctalia.colors.secondary,inactive_border = noctalia.colors.primary },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 0.95,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})
-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- Gets rid of the pop-up messages
hl.config({

        ecosystem = {
            no_donation_nag = true,
            no_update_news = true,
        },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },
})


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
       allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
   },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})
hl.window_rule ({
        -- This should fix using the controller with Steam - test later on at home system and get rid of this message once verified.  Thanks to https://github.com/omacom/omarchy/pull/9667...probably Clauded, but it makes sense
        name = "fix-controller-idler",
        match = {
            class = "^steam_app_.*$",       
        },
        
        idle_inhibit = "focus",
    })

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
