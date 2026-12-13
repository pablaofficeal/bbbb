-- ================================================================
--  Hyprland — Graphite (Lua, Hyprland 0.57+)
--  Перенесено из hyprland.conf (hyprlang удалён в 0.57).
--  Старый конфиг: hyprland.conf.pre-0.57
--  Графит: почти монохром, один сдержанный акцент.
--  Фон #121416 · Панель #181b1e · Текст #e6e8ea · Акцент #8fa8c8 · Рамка #2a2f34
-- ================================================================

-- ---------- Монитор ----------
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@59.98",
    position = "0x0",
    scale    = 1,
})

-- ---------- Переменные ----------
local terminal    = "kitty"
local fileManager = "kitty --class yazi -e yazi"   -- было: thunar
local menu        = "qs ipc call popup toggle launcher"   -- было: wofi --show drun
local mainMod     = "SUPER"

-- ---------- Автозапуск ----------
hl.on("hyprland.start", function()
    -- Quickshell: панель + уведомления + OSD (~/.config/quickshell)
    -- (вернуть HyprPanel: заменить "qs" на "hyprpanel"; бэкап: hyprland.lua.pre-quickshell)
    hl.exec_cmd("qs")
    -- hl.exec_cmd("waybar")
    -- hl.exec_cmd("mako")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("dunstctl quit")
    hl.exec_cmd("swww-daemon")
    -- обои ставит Quickshell (запоминает последние, Super+G — выбор)
    -- hl.exec_cmd("sleep 1 && swww img /home/pabla/Pictures/shits/space-portal-galaxy-desktop-wallpaper.jpg -t fade --transition-duration 2")
end)

-- ---------- Окружение ----------
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "default")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("MOZ_DISABLE_RDD_SANDBOX", "1")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("GTK_USE_PORTAL", "1")
hl.env("NIXOS_OZONE_WL", "1")

-- ---------- Внешний вид ----------
hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 10,
        border_size = 2,
        col = {
            active_border   = "rgba(8fa8c8cc)",
            inactive_border = "rgba(2a2f34ff)",
        },
        layout                  = "dwindle",
        resize_on_border        = true,
        extend_border_grab_area = 15,
        hover_icon_on_border    = false,
        allow_tearing           = false,

        snap = {
            enabled        = true,
            window_gap     = 5,
            monitor_gap    = 10,
            border_overlap = false,
        },
    },

    decoration = {
        rounding           = 12,
        rounding_power     = 2.5,
        active_opacity     = 0.97,
        inactive_opacity   = 0.92,
        fullscreen_opacity = 1.0,

        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            sharp          = false,
            color          = "rgba(00000088)",
            color_inactive = "rgba(00000044)",
            offset         = { 0, 2 },
            scale          = 1.0,
        },

        blur = {
            enabled                   = true,
            size                      = 8,
            passes                    = 3,
            ignore_opacity            = true,
            new_optimizations         = true,
            xray                      = false,
            noise                     = 0.0117,
            contrast                  = 1.0,
            brightness                = 1.0,
            vibrancy                  = 0.0,
            vibrancy_darkness         = 0.0,
            special                   = false,
            popups                    = true,
            popups_ignorealpha        = 0.6,
            input_methods             = true,
            input_methods_ignorealpha = 0.7,
        },
    },

    animations = {
        enabled = true,
    },
})

-- ---------- Анимации ----------
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

hl.animation({ leaf = "global",           enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",           enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",          enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 5.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeIn",           enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",          enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",             enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",           enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",     enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",    enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",     enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "zoomFactor",       enabled = true, speed = 7,    bezier = "quick" })

-- ---------- Раскладки окон ----------
hl.config({
    dwindle = {
        preserve_split               = true,
        smart_split                  = false,
        smart_resizing               = true,
        permanent_direction_override = false,
        special_scale_factor         = 0.9,
        split_width_multiplier       = 1.0,
        force_split                  = 0,
        default_split_ratio          = 1.0,
    },

    master = {
        new_status     = "master",
        mfact          = 0.55,
        new_on_top     = false,
        orientation    = "left",
        smart_resizing = true,
        drop_at_cursor = true,
    },
})

-- ---------- Прочее ----------
hl.config({
    misc = {
        force_default_wallpaper      = 0,
        disable_hyprland_logo        = true,
        disable_splash_rendering     = true,
        background_color             = "rgba(121416ff)",
        mouse_move_enables_dpms      = true,
        key_press_enables_dpms       = true,
        always_follow_on_dnd         = true,
        layers_hog_keyboard_focus    = true,
        enable_swallow               = false,
        swallow_regex                = "^(kitty|Alacritty)$",
        focus_on_activate            = false,
        mouse_move_focuses_monitor   = true,
        allow_session_lock_restore   = false,
        middle_click_paste           = false,
        animate_manual_resizes       = true,
        animate_mouse_windowdragging = true,
    },
})

-- ---------- Ввод и фокус ----------
hl.config({
    input = {
        kb_layout  = "us,ru",
        kb_variant = "",
        kb_model   = "",
        kb_options = "grp:win_space_toggle",
        kb_rules   = "",

        -- Фокус за мышью, но с мёртвой зоной — не дёргается при мелких движениях
        follow_mouse               = 1,
        follow_mouse_threshold     = 10,
        follow_mouse_shrink        = 8,
        mouse_refocus              = true,
        float_switch_override_focus = 1,
        focus_on_close             = 2,

        sensitivity   = 0,
        accel_profile = "flat",

        touchpad = {
            natural_scroll          = false,
            disable_while_typing    = true,
            clickfinger_behavior    = false,
            middle_button_emulation = true,
            tap_to_click            = true,
            drag_lock               = false,
            scroll_factor           = 1.0,
        },
    },

    xwayland = {
        force_zero_scaling = true,
    },

    opengl = {
        nvidia_anti_flicker = true,
    },

    render = {
        direct_scanout = 1,
    },

    cursor = {
        sync_gsettings_theme     = true,
        no_hardware_cursors      = 0,
        no_break_fs_vrr          = false,
        min_refresh_rate         = 24,
        hotspot_padding          = 1,
        inactive_timeout         = 5,
        persistent_warps         = false,
        warp_on_change_workspace = 0,
    },

    ecosystem = {
        no_update_news   = false,
        no_donation_nag  = true,
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- ---------- Правила воркспейсов ----------
hl.workspace_rule({ workspace = "special:magic", on_created_empty = "kitty" })

-- ---------- Слои: размытие панелей ----------
hl.layer_rule({ name = "blur-wofi",   match = { namespace = "wofi" }, blur = true, ignore_alpha = 0.5 })
-- меню и уведомления HyprPanel
hl.layer_rule({ name = "blur-hyprpanel", match = { namespace = "^(.*menu|notifications-window|indicator)$" }, blur = true, ignore_alpha = 0.6 })
hl.layer_rule({ name = "blur-quickshell", match = { namespace = "^quickshell:.*$" }, blur = true, ignore_alpha = 0.5 })

-- ---------- Правила окон ----------
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

local floating = {
    "^(pavucontrol)$",
    "^(nm-connection-editor)$",
    "^(blueman-manager)$",
    "^(xdg-desktop-portal-gtk)$",
    "^(org.gnome.Calculator)$",
}
for _, cls in ipairs(floating) do
    hl.window_rule({ name = "float-" .. cls, match = { class = cls }, float = true })
end

hl.window_rule({ name = "float-thunar-ops", match = { class = "^(thunar)$", title = "^(.*File Operation.*)$" }, float = true })
hl.window_rule({ name = "float-pip",        match = { title = "^(.*Picture-in-Picture.*)$" }, float = true })
hl.window_rule({ name = "pavucontrol",      match = { class = "^(pavucontrol)$" }, center = true, size = "800 500" })
hl.window_rule({ name = "center-nm-editor", match = { class = "^(nm-connection-editor)$" }, center = true })
hl.window_rule({ name = "steam-popups",     match = { class = "^(steam)$", title = "^()$" }, stay_focused = true, min_size = "1 1" })
-- kitty прозрачен сам (background_opacity), окну дополнительная прозрачность не нужна
hl.window_rule({ name = "opacity-kitty",    match = { class = "^(kitty)$" },  opacity = "1.0 1.0" })
hl.window_rule({ name = "opacity-editors",  match = { class = "^(code.*|Code.*|cursor.*)$" }, opacity = "1.0 0.95" })

-- XWayland: фикс перетаскивания (из шаблона 0.57)
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- ================================================================
--  Бинды
-- ================================================================

-- --- Запуск и управление ---
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("jetbrains-toolbox"))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + M", hl.dsp.exit())

-- --- Уведомления ---
hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("qs ipc call popup toggle control"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("qs ipc call notifs clear"))
hl.bind(mainMod .. " + D",         hl.dsp.exec_cmd("qs ipc call popup toggle dashboard"))
hl.bind(mainMod .. " + G",         hl.dsp.exec_cmd("qs ipc call popup toggle themes"))

-- --- Фокус ---
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- --- Рабочие столы ---
for i = 1, 10 do
    local key = i % 10 -- 10 → клавиша 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- --- Особый воркспейс ---
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- --- Мышь ---
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m region"))

-- --- Мультимедиа ---
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+ && qs ipc call brightness refresh"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%- && qs ipc call brightness refresh"),                  { locked = true, repeating = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Цвета рамок от темы Quickshell (файл генерируется при смене темы)
pcall(dofile, os.getenv("HOME") .. "/.config/hypr/theme.lua")
