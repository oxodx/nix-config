local function toggle(program)
  local prog = program:sub(1, 14)
  return "pkill " .. prog .. " || uwsm app -- " .. program
end

local function runOnce(program)
  return "pgrep " .. program .. " || uwsm app -- " .. program
end

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mod .. " + ALT + mouse:272", hl.dsp.window.resize(), { mouse = true })

hl.bind(mod .. " + SHIFT + E", hl.dsp.exec_cmd("pkill Hyprland"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + G", hl.dsp.group.toggle())
hl.bind(mod .. " + SHIFT + N", hl.dsp.group.next())
hl.bind(mod .. " + SHIFT + P", hl.dsp.group.prev())
hl.bind(mod .. " + R", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + T", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())

hl.bind(mod .. " + Return", hl.dsp.exec_cmd("uwsm app -- footclient"))
hl.bind(mod .. " + Escape", hl.dsp.exec_cmd(toggle("wlogout") .. " -p layer-shell"))
hl.bind(mod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mod .. " + I", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mod .. " + O", hl.dsp.exec_cmd(runOnce("wl-ocr")))
hl.bind("XF86Favorites", hl.dsp.exec_cmd(runOnce("wl-ocr")))
hl.bind("XF86Calculator", hl.dsp.exec_cmd(toggle("gnome-calculator")))
hl.bind(mod .. " + U", hl.dsp.exec_cmd("XDG_CURRENT_DESKTOP=gnome " .. runOnce("gnome-control-center")))

hl.bind(mod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "d" }))

local areaScreenshot = runOnce("hyprscreenshot")
local record = runOnce("gpu-screen-recorder-gtk")
hl.bind("Print", hl.dsp.exec_cmd(areaScreenshot))
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd(areaScreenshot))
hl.bind("ALT + Print", hl.dsp.exec_cmd(record))
hl.bind(mod .. " + SHIFT + ALT + R", hl.dsp.exec_cmd(record))

hl.bind(mod .. " + bracketleft", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mod .. " + bracketright", hl.dsp.focus({ workspace = "m+1" }))

hl.bind(mod .. " + SHIFT + bracketleft", hl.dsp.focus({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + bracketright", hl.dsp.focus({ monitor = "r" }))

hl.bind(mod .. " + SHIFT + ALT + bracketleft", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mod .. " + SHIFT + ALT + bracketright", hl.dsp.workspace.move({ monitor = "r" }))

for i = 1, 10 do
  local key = i % 10
  hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mod .. " + SUPER_L", function()
  local ws = hl.get_active_workspace()
  if not ws.has_fullscreen then
    hl.dispatch(hl.dsp.exec_cmd("vicinae toggle"))
  end
end, { release = true })

-- Pause/Break is a different keysym from a dedicated media key.
for _, key in ipairs({ "Pause", "XF86AudioPlay", "XF86AudioPause" }) do
  hl.bind(key, hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
end
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })

hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%+"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l '1.0' @DEFAULT_AUDIO_SINK@ 6%-"),
  { locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("bright -q -A 5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("bright -q -U 5"), { locked = true, repeating = true })
