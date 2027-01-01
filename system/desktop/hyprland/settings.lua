hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("HYPRCURSOR_THEME", cursorName)
hl.env("HYPRCURSOR_SIZE", cursorSize)
hl.env("GRIMBLAST_NO_CURSOR", "0")

hl.on("hyprland.start", function()
  hl.exec_cmd("hyprctl setcursor " .. cursorName .. " " .. cursorSize)
  hl.exec_cmd("hyprlock")
end)

hl.config({
  general = {
    gaps_in = gapsIn,
    gaps_out = gapsOut,
    border_size = 1,
    col = {
      active_border = darkActiveBorder,
      inactive_border = darkInactiveBorder,
    },
    allow_tearing = true,
    resize_on_border = true,
  },

  decoration = {
    rounding = rounding,
    rounding_power = roundingPower,
    dim_inactive = true,
    dim_strength = 0.1,
    blur = {
      enabled = true,
      brightness = 1.0,
      contrast = 1.0,
      noise = 0.01,
      vibrancy = 0.2,
      vibrancy_darkness = 0.5,
      passes = 4,
      size = 7,
      popups = true,
      popups_ignorealpha = 0.2,
    },
    shadow = {
      enabled = true,
      color = "rgba(00000055)",
      offset = { 0, 15 },
      range = 100,
      render_power = 2,
      scale = 0.97,
    },
  },

  animations = {
    enabled = true,
  },

  group = {
    groupbar = {
      font_size = 12,
      font_weight_active = "bold",
      gradients = false,
      height = 20,
      indicator_height = 20,
      rounding = rounding,
      rounding_power = roundingPower,
      text_color = darkTextColor,
      text_color_inactive = darkTextColorInactive,
      text_offset = -20,
      col = {
        active = darkGroupActiveColor,
        inactive = darkGroupInactiveColor,
      },
    },
    col = {
      border_active = darkActiveBorder,
      border_inactive = darkInactiveBorder,
    },
  },

  input = {
    kb_layout = "us",
    follow_mouse = 1,
    focus_on_close = 1,
    accel_profile = "flat",
    tablet = {
      output = "current",
    },
  },

  dwindle = {
    preserve_split = true,
  },

  misc = {
    bell_sound = bellSound,
    force_default_wallpaper = 0,
    animate_mouse_windowdragging = false,
    vrr = 2,
    mouse_move_enables_dpms = true,
    key_press_enables_dpms = true,
    focus_on_activate = true,
  },

  gestures = {
    workspace_swipe_forever = true,
  },

  xwayland = {
    force_zero_scaling = true,
  },

  debug = {
    disable_logs = false,
  },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({
  fingers = 4,
  direction = "left",
  action = function()
    hl.dsp.window.move({ monitor = "-1" })
  end
})
hl.gesture({
  fingers = 4,
  direction = "right",
  action = function()
    hl.dsp.window.move({ monitor = "+1" })
  end
})
hl.gesture({
  fingers = 4,
  direction = "pinch",
  action = function()
    hl.dsp.window.fullscreen()
  end
})

for k, v in ipairs(screencopyPerms) do
  hl.permission({ binary = v, type = "screencopy", mode = "allow" })
end
