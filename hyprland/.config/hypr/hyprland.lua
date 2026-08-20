-- Hyprland Configuration (Lua)
-- https://wiki.hypr.land/Configuring/

-- ==================
-- MONITOR CONFIG
-- ==================
hl.monitor({ output = "DP-3",   mode = "3840x2160@60", position = "0x0",    scale = 1 })
hl.monitor({ output = "DP-2",   mode = "3840x2160@60", position = "3840x0", scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "3840x2160@60", position = "3840x0", scale = 1 })
hl.monitor({ output = "DP-1",   mode = "3840x2160@60", position = "7680x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- ==================
-- STARTUP APPS
-- ==================
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start hyprland-session.target")
    hl.exec_cmd("bash -c 'wl-paste --watch cliphist store &'")
end)

-- ==================
-- INPUT CONFIG
-- ==================
hl.config({
    input = {
        kb_layout = "varmilo",
        numlock_by_default = true,
    },
    misc = {
        middle_click_paste = false,
    },
    
})

-- ==================
-- GENERAL LAYOUT
-- ==================
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 0,
        col = {
            active_border   = "rgba(707070ff)",
            inactive_border = "rgba(d0d0d0ff)",
        },
        layout = "dwindle",
    },
})

-- ==================
-- DECORATION
-- ==================
hl.config({
    decoration = {
        rounding = 12,
        active_opacity   = 1.0,
        inactive_opacity = 0.9,
        shadow = {
            enabled      = true,
            range        = 30,
            render_power = 5,
            offset       = "0 5",
            color        = "rgba(00000070)",
        },
    },
})

-- ==================
-- ANIMATIONS
-- ==================
hl.config({ animations = { enabled = true } })

hl.animation({ leaf = "windowsIn",   enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 3, bezier = "default" })
hl.animation({ leaf = "border",      enabled = true, speed = 3, bezier = "default" })

-- ==================
-- LAYOUTS
-- ==================
hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        mfact = 0.5,
    },
})

-- ==================
-- MISC
-- ==================
hl.config({
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        vrr = 1,
    },
})

-- ==================
-- WINDOW RULES
-- ==================
hl.window_rule({
    name = "windowrule-2",
    rounding = 12,
    border_size = 0,
    match = { class = "^(org%.gnome%.)" },
})

hl.window_rule({
    name = "windowrule-3",
    tile = true,
    match = { class = "^(gnome-control-center)$" },
})

hl.window_rule({
    name = "windowrule-4",
    tile = true,
    match = { class = "^(pavucontrol)$" },
})

hl.window_rule({
    name = "windowrule-6",
    float = true,
    match = { class = "^(gnome-calculator)$" },
})

hl.window_rule({
    name = "windowrule-10",
    float = true,
    match = { class = "^(steam)$" },
})

hl.window_rule({
    name = "windowrule-11",
    float = true,
    match = { class = "^(xdg-desktop-portal)$" },
})

hl.window_rule({
    name = "windowrule-14",
    border_size = 0,
    match = { class = "^(com%.mitchellh%.ghostty)$" },
})

hl.window_rule({
    name = "windowrule-16",
    float = true,
    match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" },
})

-- DMS windows floating by default
hl.window_rule({
    name = "windowrule-18",
    float = true,
    match = { class = "^(org%.quickshell)$" },
})

hl.window_rule({
    name = "windowrule-19",
    opacity = "0.9 0.9",
    match = { float = false, focus = false },
})

--hl.window_rule({
--    name = "jetbrains_float_has_min_size",
--    min_size = "800 600",
--    match = { class = "^(jetbrains-.*)$", title = "^$", float = true },
--})

-- ==================
-- Jetbrains
-- ==================

-- Center popups/find windows
--hl.window_rule({
--    name = "windowrule-7",
--    tag = "+jetbrains",
--    min_size = "(monitor_w*0.5) (monitor_h*0.5)",
--    match = { class = "^(jetbrains-.*)", title = "^()$", float = true },
--})

hl.window_rule({
    name = "jetbrains-focus",
    no_follow_mouse = true,
    match = { class = "^(jetbrains-.*)$" },
})

-- hl.window_rule({
--    name = "windowrule-8",
--    center = true,
--    stay_focused = true,
--    border_size = 0,
--    match = { tag = "jetbrains" },
--})


-- ==================
-- LAYER RULES
-- ==================
hl.layer_rule({
    name = "layerrule-1",
    no_anim = true,
    match = { namespace = "^(quickshell)$" },
})

-- ==================
-- KEYBINDINGS
-- ==================
local mod = "SUPER"

-- === Application Launchers ===
hl.bind(mod .. " + Return",      hl.dsp.exec_cmd("ghostty"))
hl.bind(mod .. " + TAB",         hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind(mod .. " + V",           hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind(mod .. " + M",           hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))
hl.bind(mod .. " + comma",       hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind(mod .. " + N",           hl.dsp.exec_cmd("dms ipc call notifications toggle"))
hl.bind(mod .. " + SHIFT + N",   hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind(mod .. " + Y",           hl.dsp.exec_cmd("dms ipc call dankdash wallpaper"))
hl.bind(mod .. " + space",       hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))

-- === Cheat sheet ===
hl.bind(mod .. " + SHIFT + slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))

-- === Security ===
hl.bind(mod .. " + ALT + L",    hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind(mod .. " + SHIFT + E",  hl.dsp.exit())
hl.bind("CTRL + ALT + Delete",  hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))

-- === Audio Controls ===
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("dms ipc call audio mute"),    { locked = true })
hl.bind("F10",                  hl.dsp.exec_cmd("dms ipc call audio mute"))
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("F6",                   hl.dsp.exec_cmd("dms ipc call audio micmute"))
hl.bind("F8",                   hl.dsp.exec_cmd("playerctl -a -p spotify play-pause"))
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl -p spotify -a next"))
hl.bind("F9",                   hl.dsp.exec_cmd("playerctl -p spotify -a next"))
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl -p spotify -a previous"))
hl.bind("F7",                   hl.dsp.exec_cmd("playerctl -p spotify -a previous"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("amixer set Master -q 5%+"), { locked = true, repeating = true })
hl.bind("F12",                  hl.dsp.exec_cmd("amixer set Master -q 5%+"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("amixer set Master -q 5%-"), { locked = true, repeating = true })
hl.bind("F11",                  hl.dsp.exec_cmd("amixer set Master -q 5%-"), { repeating = true })

-- === Work stuff ===
hl.bind("F5", hl.dsp.exec_cmd("dev safe"))
hl.bind("F1", hl.dsp.exec_cmd("dev x"))

-- === Brightness Controls ===
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("dms ipc call brightness increment 5 ''"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("dms ipc call brightness decrement 5 ''"), { locked = true, repeating = true })

-- === Window Management ===
hl.bind(mod .. " + Q",          hl.dsp.window.close())
hl.bind(mod .. " + F",          hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mod .. " + SHIFT + F",  hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(mod .. " + SHIFT + T",  hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mod .. " + W",          hl.dsp.window.group({ action = "toggle" }))

-- === Focus Navigation ===
hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + H",     hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + J",     hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + K",     hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + L",     hl.dsp.focus({ direction = "right" }))

-- === Window Movement ===
hl.bind(mod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))
hl.bind(mod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + H",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + J",     hl.dsp.window.move({ direction = "down" }))
hl.bind(mod .. " + SHIFT + K",     hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + L",     hl.dsp.window.move({ direction = "right" }))

-- === Column Navigation ===
hl.bind(mod .. " + Home", hl.dsp.focus({ window = "first" }))
hl.bind(mod .. " + End",  hl.dsp.focus({ window = "last" }))

-- === Monitor Navigation ===
hl.bind(mod .. " + CTRL + left",  hl.dsp.focus({ monitor = "l" }))
hl.bind(mod .. " + CTRL + right", hl.dsp.focus({ monitor = "r" }))
hl.bind(mod .. " + CTRL + H",     hl.dsp.focus({ monitor = "l" }))
hl.bind(mod .. " + CTRL + J",     hl.dsp.focus({ monitor = "d" }))
hl.bind(mod .. " + CTRL + K",     hl.dsp.focus({ monitor = "u" }))
hl.bind(mod .. " + CTRL + L",     hl.dsp.focus({ monitor = "r" }))

-- === Move to Monitor ===
hl.bind(mod .. " + SHIFT + CTRL + left",  hl.dsp.window.move({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + CTRL + down",  hl.dsp.window.move({ monitor = "d" }))
hl.bind(mod .. " + SHIFT + CTRL + up",    hl.dsp.window.move({ monitor = "u" }))
hl.bind(mod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "r" }))
hl.bind(mod .. " + SHIFT + CTRL + H",     hl.dsp.window.move({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + CTRL + J",     hl.dsp.window.move({ monitor = "d" }))
hl.bind(mod .. " + SHIFT + CTRL + K",     hl.dsp.window.move({ monitor = "u" }))
hl.bind(mod .. " + SHIFT + CTRL + L",     hl.dsp.window.move({ monitor = "r" }))

-- === Workspace Navigation ===
hl.bind(mod .. " + Page_Down",   hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + Page_Up",     hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + U",           hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + I",           hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mod .. " + CTRL + down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mod .. " + CTRL + up",   hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mod .. " + CTRL + U",    hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mod .. " + CTRL + I",    hl.dsp.window.move({ workspace = "e-1" }))

-- === Move Workspaces ===
hl.bind(mod .. " + SHIFT + Page_Down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mod .. " + SHIFT + Page_Up",   hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mod .. " + SHIFT + U",         hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mod .. " + SHIFT + I",         hl.dsp.window.move({ workspace = "e-1" }))

-- === Mouse Wheel Navigation ===
hl.bind(mod .. " + mouse_down",        hl.dsp.focus({ workspace = "e+1" }), { mouse = true })
hl.bind(mod .. " + mouse_up",          hl.dsp.focus({ workspace = "e-1" }), { mouse = true })
hl.bind(mod .. " + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e+1" }), { mouse = true })
hl.bind(mod .. " + CTRL + mouse_up",   hl.dsp.window.move({ workspace = "e-1" }), { mouse = true })

-- === Numbered Workspaces ===
for i = 0, 9 do
    local key = tostring(i)
    local ws  = i == 0 and 10 or i
    hl.bind(mod .. " + " .. key,          hl.dsp.focus({ workspace = ws }))
    hl.bind(mod .. " + SHIFT + " .. key,  hl.dsp.window.move({ workspace = ws }))
end

-- === Column Management ===
hl.bind(mod .. " + bracketleft",  hl.dsp.layout("preselect l"))
hl.bind(mod .. " + bracketright", hl.dsp.layout("preselect r"))

-- === Sizing & Layout ===
hl.bind(mod .. " + R",          hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + CTRL + F",   hl.dsp.window.fullscreen())

-- === Move/resize with mouse ===
hl.bind(mod .. " + mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273",  hl.dsp.window.resize(), { mouse = true })

-- === Resize with keyboard ===
-- hl.bind(mod .. " + code:20",       hl.dsp.window.resize({ delta = "-100 0" }))
-- hl.bind(mod .. " + code:21",       hl.dsp.window.resize({ delta = "100 0" }))
-- hl.bind(mod .. " + minus",         hl.dsp.window.resize({ delta = "-10% 0" }),  { repeating = true })
-- hl.bind(mod .. " + equal",         hl.dsp.window.resize({ delta = "10% 0" }),   { repeating = true })
-- hl.bind(mod .. " + SHIFT + minus", hl.dsp.window.resize({ delta = "0 -10%" }),  { repeating = true })
-- hl.bind(mod .. " + SHIFT + equal", hl.dsp.window.resize({ delta = "0 10%" }),   { repeating = true })

-- === Screenshots ===
hl.bind("Print",       hl.dsp.exec_cmd("dms screenshot --stdout | swappy -f -"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot full"))
hl.bind("ALT + Print",  hl.dsp.exec_cmd("dms screenshot window"))

-- === System Controls ===
hl.bind(mod .. " + SHIFT + P", hl.dsp.dpms({ action = "toggle" }))

-- Source outputs config (no direct Lua equivalent; require it as a module)
-- require("dms/outputs")