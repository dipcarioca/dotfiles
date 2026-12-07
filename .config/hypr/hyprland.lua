-----------------------
---- HYPRLAND :D  ------
-----------------------

------------------
---- MONITORS ----
------------------

hl.monitor({ output = "eDP-1",     mode = "1920x1080@60", position = "0x0",    scale = 1 }) -- primary monitor
hl.monitor({ output = "HDMI-A-2",  mode = "1440x900@75",  position = "1920x0", scale = 1 }) -- secondary monitor

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager  = "dolphin"
local browser      = "firefox"
local menu         = "noctalia msg panel-toggle launcher"
local screenshot = "noctalia msg panel-toggle alexander/screen-toolkit:panel"
local powermenu    = "noctalia msg panel-toggle session"
local taskmanager  = "noctalia msg panel-toggle tordex/processes:panel"
local emojiselector = "noctalia msg panel-toggle launcher /emo"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("hyprctl setcursor oreo_black_cursors 24")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("noctalia")
    hl.exec_cmd("kbuildsycoca6")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME", "oreo_black_cursors")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.env("LIBVA_DRIVER_NAME", "iHD")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("GTK_USE_PORTAL", "1")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("SDL_VIDEODRIVER", "wayland,x11")
hl.env("SDL_VIDEO_EGL_ALLOW_TRANSPARENCY", "1")
hl.env("GDK_SCALE", "1")
hl.env("GTK_THEME", "Fluent-Dark")
hl.env("GTK_APPLICATION_PREFER_DARK_THEME", "1")

hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_MENU_PREFIX", "arch-")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 3,
        gaps_out = 15,

        border_size = 3,

        col = {
            active_border   = "0xff2958a6",
            inactive_border = "rgba(3132400a)",
        },

        resize_on_border = false,

        allow_tearing = true,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 6,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = false,
        },

        blur = {
            enabled  = true,
            size     = 1,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true, 
    },
})

hl.curve("snap", { type = "bezier", points = { {0.22, 1}, {0.36, 1} } })

hl.animation({ leaf = "global",        enabled = true,  speed = 2.5, bezier = "snap" })

hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 2.5, bezier = "snap", style = "popin 90%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 2,   bezier = "snap", style = "popin 90%" })
hl.animation({ leaf = "windowsMove",   enabled = true,  speed = 2.5, bezier = "snap" })

hl.animation({ leaf = "fade",          enabled = true,  speed = 2,   bezier = "snap" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 2.5, bezier = "snap", style = "fade" })

hl.animation({ leaf = "border",        enabled = false })
hl.animation({ leaf = "borderangle",   enabled = false })
hl.animation({ leaf = "layers",        enabled = false })
hl.animation({ leaf = "fadeLayers",    enabled = false })

-- master
hl.config({
    master = {
        new_status = "master",
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper   = 0,
        disable_hyprland_logo     = true,
        disable_splash_rendering  = true,
        focus_on_activate         = true,
        mouse_move_enables_dpms   = true,
        key_press_enables_dpms    = true,
        font_family               = "JetBrainsMono Nerd Font",
        vrr                       = 0,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "br",
        follow_mouse = 1,

        touchpad = {
            natural_scroll        = false,
            disable_while_typing  = false,
            clickfinger_behavior  = false,
            scroll_factor         = 0.5,
        },
    },

    xwayland = {
        force_zero_scaling = true,
    },
})

hl.device({
    name        = "elan0b00:00-04f3:3192-touchpad",
    sensitivity = 0.2,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN",  hl.dsp.exec_cmd(terminal))                       -- my terminal
hl.bind(mainMod .. " + E",       hl.dsp.exec_cmd(fileManager))                    -- my file manager
hl.bind(mainMod .. " + D",       hl.dsp.exec_cmd(menu))                           -- menu for applications
hl.bind(mainMod .. " + F",       hl.dsp.exec_cmd(browser))                        -- my browser (i love firefox <3)
hl.bind(mainMod .. " + P",       hl.dsp.exec_cmd(powermenu))                      -- powermenu
hl.bind("Insert",                hl.dsp.exec_cmd(screenshot))                     -- screenshot
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd(taskmanager))                   -- taskmanager 
hl.bind(mainMod .. " + period",  hl.dsp.exec_cmd(emojiselector))

hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. "+ Q", hl.dsp.window.kill())
hl.bind(mainMod .. " + M",         hl.dsp.exit())
hl.bind(mainMod .. " + TAB",       hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SHIFT + F11"            , hl.dsp.window.fullscreen({ mode = 0 })) 

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
    local key = i % 10 -- 10 vira tecla 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- primary monitor 
hl.workspace_rule({ workspace = 1, monitor = "eDP-1" })
hl.workspace_rule({ workspace = 2, monitor = "eDP-1" })
hl.workspace_rule({ workspace = 3, monitor = "eDP-1" })
hl.workspace_rule({ workspace = 4, monitor = "eDP-1" })
hl.workspace_rule({ workspace = 5, monitor = "eDP-1" })

-- secondary 
hl.workspace_rule({ workspace = 6,  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = 7,  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = 8,  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = 9,  monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = 10, monitor = "HDMI-A-2" })

hl.window_rule({name = "suppress-maximize-events", match = { class = ".*" }, suppress_event = "maximize"})
hl.window_rule({name = "file-picker", match  = { class = "^(org.freedesktop.impl.portal.desktop.kde)$" }, float  = true, size   = "1030 660", center = true})
hl.window_rule({name   = "ark", match  = { class = "^(org.kde.ark)$" }, float  = true, size = "1030 600", center = true})
hl.window_rule({name   = "file-picker", match  = { class = "^(org.kde.gwenview)$" }, float  = true, size   = "1030 660", center = true})
hl.window_rule({name   = "steam-friends", match  = { title = "^(Lista de amigos)$" }, float  = true, size   = "409 883", center = true})
hl.window_rule({name   = "steam-config", match  = { title = "^(Steam — Configurações)$" }, float  = true, size   = "1072 791", center = true})


hl.window_rule({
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

