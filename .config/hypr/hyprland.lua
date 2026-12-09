-- Radin Hyprland config - Fedora 44 / Hyprland 0.56+
-- Clean workflow, native Wayland utilities, SUPER as main modifier.

local mod = "SUPER"
local terminal = "alacritty"
local launcher = "rofi -show drun -theme ~/.config/rofi/config.rasi"
-----------------
-- MONITOR
-----------------
require("monitors")

-----------------
-- ENVIRONMENT
-----------------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "Adwaita:dark")
-----------------
-- CORE CONFIG
-----------------
hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 2,
        layout = "dwindle",
        resize_on_border = true,
    },

    decoration = {
        rounding = 5,
        active_opacity = 1.0,
        inactive_opacity = 0.98,

        shadow = {
            enabled = true,
        },

        blur = {
            enabled = true,

    size = 6,
    passes = 1,
    new_optimizations = true,
    variant = "kawase",
    special = false,       
    },
    },

    animations = {
        enabled = true,
    },

    input = {
        -- English + Persian
        kb_layout = "us,ir",
        kb_variant = ",",
        kb_options = "",
        resolve_binds_by_sym = false,

        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
        middle_click_paste = true,
    },
})

-----------------
-- ANIMATIONS
-----------------

hl.curve("fast", {
    type = "bezier",
    points = {
        { 0.16, 1.0 },
        { 0.3, 1.0 },
    },
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 3,
    bezier = "fast",
    style = "slidefade 15%",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 3,
    bezier = "fast",
})

-----------------
-- AUTOSTART
-----------------
hl.on("hyprland.start", function()

    hl.exec_cmd(
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
    )
    hl.exec_cmd("pgrep -x hyprpaper >/dev/null || hyprpaper")
    -- Top bar
    hl.exec_cmd(
        "command -v waybar >/dev/null 2>&1 && waybar"
    )

    -- NetworkManager tray

    -- Idle / automatic lock
    hl.exec_cmd(
        "command -v hypridle >/dev/null 2>&1 && hypridle"
    )

    -- Polkit agent
    hl.exec_cmd(
        "systemctl --user start hyprpolkitagent"
    )

    -- Notifications
    hl.exec_cmd( "swaync" )
end)

-----------------
-- APPLICATIONS
-----------------

-- Terminal
hl.bind(
    mod .. " + Return",
    hl.dsp.exec_cmd(terminal)
)

-- Application launcher
hl.bind(
    mod .. " + D",
    hl.dsp.exec_cmd(launcher)
)

-- Close active window
hl.bind(
    mod .. " + Q",
    hl.dsp.window.close()
)

-- Fullscreen
hl.bind(
    mod .. " + F",
    hl.dsp.window.fullscreen({
        action = "toggle",
        mode = "fullscreen"
    })
)

-- Floating / tiled
hl.bind(
    mod .. " + SHIFT + space",
    hl.dsp.window.float({
        action = "toggle"
    })
)

-----------------
-- LOCK
-----------------

-- Super + L
hl.bind(
    mod .. " + L",
hl.dsp.exec_cmd("loginctl lock-session")
)

-----------------
-- POWER MENU
-----------------

hl.bind(
    mod .. " + SHIFT + E",
    hl.dsp.exec_cmd(
        "$HOME/.config/hypr/scripts/power-menu.sh"
    )
)

-----------------
-- LANGUAGE
-----------------

-- Super + Space
-- English <-> Persian
hl.bind(
    mod .. " + space",
    hl.dsp.exec_cmd(
        "hyprctl switchxkblayout all next"
    ),     { locked = true }
)

-----------------
-- FOCUS WINDOWS
-----------------

hl.bind(
    mod .. " + Left",
    hl.dsp.focus({ direction = "left" })
)

hl.bind(
    mod .. " + Right",
    hl.dsp.focus({ direction = "right" })
)

hl.bind(
    mod .. " + Up",
    hl.dsp.focus({ direction = "up" })
)

hl.bind(
    mod .. " + Down",
    hl.dsp.focus({ direction = "down" })
)

-----------------
-- MOVE WINDOWS
-----------------

hl.bind(
    mod .. " + SHIFT + Left",
    hl.dsp.window.move({ direction = "left" })
)

hl.bind(
    mod .. " + SHIFT + Right",
    hl.dsp.window.move({ direction = "right" })
)

hl.bind(
    mod .. " + SHIFT + Up",
    hl.dsp.window.move({ direction = "up" })
)

hl.bind(
    mod .. " + SHIFT + Down",
    hl.dsp.window.move({ direction = "down" })
)

-----------------
-- TILED / FLOATING FOCUS
-----------------

hl.bind(mod .. " + Tab", function()

    local win = hl.get_active_window()

    if not win then
        return
    end

    hl.dispatch(
        hl.dsp.window.cycle_next({
            floating = not win.floating
        })
    )
end)

-----------------
-- LAYOUT
-----------------

-- Toggle Dwindle split
hl.bind(
    mod .. " + E",
    hl.dsp.layout("togglesplit")
)

-- Window groups / tabbed-like behavior
hl.bind(
    mod .. " + W",
    hl.dsp.group.toggle()
)

hl.bind(
    mod .. " + bracketright",
    hl.dsp.group.next()
)

hl.bind(
    mod .. " + bracketleft",
    hl.dsp.group.prev()
)

-----------------
-- SCRATCHPAD
-----------------

-- Send window to scratchpad
hl.bind(
    mod .. " + SHIFT + minus",
    hl.dsp.window.move({
        workspace = "special:scratch",
        follow = false
    })
)

-- Show / hide scratchpad
hl.bind(
    mod .. " + minus",
    hl.dsp.workspace.toggle_special("scratch")
)

-----------------
-- WORKSPACES 1..10
-----------------

for i = 1, 10 do

    -- Workspace 10 uses key 0
    local key = tostring(i % 10)

    -- Switch workspace
    hl.bind(
        mod .. " + " .. key,
        hl.dsp.focus({
            workspace = tostring(i)
        })
    )

    -- Move active window to workspace
    hl.bind(
        mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({
            workspace = tostring(i),
            follow = false
        })
    )
end

-----------------
-- SCREENSHOTS
-----------------

-- Print
-- Select area + save + copy
hl.bind(
    "Print",
    hl.dsp.exec_cmd(
        "$HOME/.config/hypr/scripts/screenshot.sh area"
    )
)

-- Super + Print
-- Full screen + save + copy
hl.bind(
    mod .. " + Print",
    hl.dsp.exec_cmd(
        "$HOME/.config/hypr/scripts/screenshot.sh full"
    )
)

-----------------
-- AUDIO
-----------------

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"
    ),
    {
        repeating = true,
        locked = true
    }
)

hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd(
        "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
    ),
    {
        repeating = true,
        locked = true
    }
)

hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd(
        "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
    ),
    {
        locked = true
    }
)

hl.bind(
    "XF86AudioMicMute",
    hl.dsp.exec_cmd(
        "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
    ),
    {
        locked = true
    }
)

-----------------
-- MEDIA
-----------------

hl.bind(
    "XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    {
        locked = true
    }
)

hl.bind(
    "XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    {
        locked = true
    }
)

hl.bind(
    "XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    {
        locked = true
    }
)

-----------------
-- BRIGHTNESS
-----------------

hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd(
        "brightnessctl set +5%"
    ),
    {
        repeating = true
    }
)

hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd(
        "brightnessctl set 5%-"
    ),
    {
        repeating = true
    }
)

-----------------
-- RESIZE MODE
-----------------

-- Enter resize mode
hl.bind(
    mod .. " + R",
    hl.dsp.submap("resize")
)

hl.define_submap("resize", function()

    hl.bind(
        "Left",
        hl.dsp.window.resize({
            x = -20,
            y = 0,
            relative = true
        }),
        {
            repeating = true
        }
    )

    hl.bind(
        "Right",
        hl.dsp.window.resize({
            x = 20,
            y = 0,
            relative = true
        }),
        {
            repeating = true
        }
    )

    hl.bind(
        "Up",
        hl.dsp.window.resize({
            x = 0,
            y = -20,
            relative = true
        }),
        {
            repeating = true
        }
    )

    hl.bind(
        "Down",
        hl.dsp.window.resize({
            x = 0,
            y = 20,
            relative = true
        }),
        {
            repeating = true
        }
    )

    -- Exit resize mode
    hl.bind(
        "Return",
        hl.dsp.submap("reset")
    )

    hl.bind(
        "Escape",
        hl.dsp.submap("reset")
    )

    hl.bind(
        mod .. " + R",
        hl.dsp.submap("reset")
    )
end)

-----------------
-- MOUSE
-----------------

-- Super + left click = move
hl.bind(
    mod .. " + mouse:272",
    hl.dsp.window.drag(),
    {
        mouse = true
    }
)

-- Super + right click = resize
hl.bind(
    mod .. " + mouse:273",
    hl.dsp.window.resize(),
    {
        mouse = true
    }
)

-----------------
-- RELOAD
-----------------

hl.bind(
    mod .. " + SHIFT + C",
    hl.dsp.exec_cmd(
        "hyprctl reload"
    )
)

hl.bind(
    mod .. " + SHIFT + R",
    hl.dsp.exec_cmd(
        "hyprctl reload"
    )
)




-----------------
-- AUTOMATIC POWER MANAGEMENT
-----------------

local last_power_state = nil

local function update_power_mode()

    local file = io.open(
        "/sys/class/power_supply/AC/online", "r"
    )

    if not file then
        return
    end

    local state = tonumber(file:read("*l"))
    file:close()

    if state ~= 0 and state ~= 1 then
        return
    end

    if state == last_power_state then
        return
    end

    last_power_state = state

    local plugged = state == 1

    hl.config({
        decoration = {
            blur = {
                enabled = plugged,
            },
            shadow = {
                enabled = plugged,
            },
        },
    })
end

-- Apply at startup and config reload
update_power_mode()

-- Check power state every 5 seconds
local power_timer = hl.timer(
    update_power_mode,
    {
        timeout = 5000,
        type = "repeat",
    }
)
