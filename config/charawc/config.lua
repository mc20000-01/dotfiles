-- Charawc config

local terminal    = { "kitty" }
local filebrowser = { "dolphin" }
local home        = assert(os.getenv("HOME"), "HOME is not set")
local palette     = require("palette")

local config = {
    env = {
        QT_QPA_PLATFORMTHEME = "qt6ct",
        QT_STYLE_OVERRIDE = "kvantum",
        XCURSOR_THEME = "sand",
        XCURSOR_SIZE = "24",
    },

    monitors = {
        { name = "eDP-1",    x = 0,    y = 0 },
        { name = "HDMI-A-1", x = 1920, y = 0 },
    },

    mod = "logo",

    rules = {
        { app_id = "music-viz", id = "ytmusic" },
    },

    tiling = {
        enabled = true,
        layout = "grid",
        gaps = { inner = 1, outer = 1 },
        smart_gaps = true,
        master = { count = 1, ratio = 55, side = "left" },
        resize_step = 40,
        insert = "after_focus",
        drag_swaps = true,
    },

    appearance = {
        wallpaper = {
            path = home .. "/Pictures/wallpapers/paper.png",
            mode = "fill",
        },
        rings = {
            { width = 1, focused = "#b8dfb7eb", unfocused = "#a82a2633" },
            { width = 1, focused = "#b80c0c0e", unfocused = "#a80c0c0e" },
        },

        titlebar = {
            enabled = true,
            height = 16,
            buttons_style = "circles",
            buttons_position = "right",
            title_position = "center",
            fullscreen_action = "maximize",
            buttons = { "close", "minimize", "fullscreen", "pin" },
            focused   = { background = "#b80c0c0e", foreground = palette.roles.fg },
            unfocused = { background = "#a80c0c0e", foreground = palette.roles.fgMuted },
            circle_colors = {
                preset = "macos",
                close = "#4b3d85",
                minimize = "#7a4a94",
                fullscreen = "#9268a8",
                pin = "#f268a8",
            },
        },

        maximize = { borders = false, titlebar = false },

        opacity = 96,
        shadowSize = 18,
        shadowColor = "#66000000",
        font = "Sarasa Mono J Nerd Font 10",
        cursor = { theme = "froggy-cursors", size = 24 },
    },

    bar = {
        enabled = true,
        position = "top",
        layer = "top",
        height = 24,
        exclusive = true,
        background = "#b00c0c0e",
        foreground = palette.roles.fg,
        accent = palette.glass.highlight,
        muted = palette.roles.fgMuted,
        font = "Sarasa Mono J Nerd Font Regular 10",
        padding = 10,
        spacing = 14,
        modules = {
            left = { "workspaces", "memory", "network", "cpu" },
            center = { "taskbar" },
            right = { "notifications", "brightness", "battery", "volume", "clock", "session" },
        },
        workspaces = { count = 9, format = "%n" },
        window = { empty = "Desktop", max_length = 64 },
        taskbar = {
            max_length = 20,
            scope = "monitor",
            overflow = "shrink",
            min_width = 56,
            max_width = 500,
            scroll_step = 80,
        },
        volume = { format = "vol %p%", format_muted = "Muted", interval = 1 },
        clock = { format = "%a %d/%m/%Y  %H:%M", interval = 5 },
        cpu = { format = "CPU %p%", interval = 1 },
        memory = { format = "RAM %p%", interval = 1 },
        network = {
            format_online = "%i",
            format_offline = "Offline",
            interval = 1,
        },
        battery = { format = "%i %p%%", interval = 10 },
        brightness = { format = "󰃠 %p%%", interval = 2 },
    },

    bindings = {
        { key = "mod+q", spawn = terminal },
        { key = "mod+e", spawn = filebrowser },
        { key = "mod+c", action = "close" },
        { key = "mod+n", spawn = { "sh", "-c", "s=\"${XDG_RUNTIME_DIR:-/tmp}/charanotif.sock\"; [ -S \"$s\" ] || s=\"/tmp/charanotif-$(id -u).sock\"; printf toggle-center | socat - UNIX-CONNECT:\"$s\"" } },
        { key = "mod+x", action = "reload" },
        { key = "mod+shift+x", action = "restart" },
        { key = "mod+r", spawn = { "rofi", "-show", "drun" } },
        { key = "mod+s", spawn = { "hyprshot", "-m", "region", "-o", home .. "/Pictures/Screenshots", "-z" } },
        { key = "mod+d", spawn = { "obs" } },
        { key = "mod+t", action = "tile_workspace" },
        { key = "mod+v", action = "tile" },
        { key = "mod+Return", action = "tile_promote" },
        { key = "mod+space", action = "tile_layout_next" },
        { key = "mod+h", action = "focus_left" },
        { key = "mod+l", action = "focus_right" },
        { key = "mod+k", action = "focus_up" },
        { key = "mod+j", action = "focus_down" },
        { key = "mod+shift+h", action = "tile_move_left" },
        { key = "mod+shift+l", action = "tile_move_right" },
        { key = "mod+shift+k", action = "tile_move_up" },
        { key = "mod+shift+j", action = "tile_move_down" },
        { key = "mod+ctrl+h", action = "tile_resize_left" },
        { key = "mod+ctrl+l", action = "tile_resize_right" },
        { key = "mod+ctrl+k", action = "tile_resize_up" },
        { key = "mod+ctrl+j", action = "tile_resize_down" },
        { key = "XF86AudioRaiseVolume", spawn = { "wpctl", "set-volume", "-l", "1.0", "@DEFAULT_AUDIO_SINK@", "5%+" } },
        { key = "XF86AudioLowerVolume", spawn = { "wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", "5%-" } },
        { key = "XF86AudioMute", spawn = { "wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "toggle" } },
        { key = "XF86MonBrightnessUp", spawn = { "brightnessctl", "set", "5%+" } },
        { key = "XF86MonBrightnessDown", spawn = { "brightnessctl", "set", "5%-" } },
        { key = "mod+m", spawn = { "sh", "-c", "kitty --class music-viz -e ~/.local/bin/yt-viz" } },
    },

    exec_once = {
        { "sh", "-c", "pkill -x mako; true" },
        { "sh", "-c", "p=$(printf '' | rofi -dmenu -password -p 'Password' 2>/dev/null || true); want=$(cat \"$HOME/.config/charawc/pin\" 2>/dev/null); [ -n \"$want\" ] && [ \"$p\" = \"$want\" ] || { notify-send 'charaWC' 'Login failed'; charactl quit; exit 1; }" },
        { "vesktop", "--enable-features=UseOzonePlatform", "--ozone-platform=wayland" },
        { "ruffle" },
        { "keepassxc" },
    },

    exec = {},
}

for workspace = 1, 9 do
    table.insert(config.bindings, {
        key = "mod+" .. workspace,
        action = "workspace",
        args = { workspace },
    })
    table.insert(config.bindings, {
        key = "mod+shift+" .. workspace,
        action = "move_workspace",
        args = { workspace },
    })
end

return config
