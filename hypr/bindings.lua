-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")
o.bind("SUPER + D", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))
o.bind("ALT + BACKSPACE", "Close window", hl.dsp.window.close())
o.rebind("SUPER + SHIFT + S", "Screenshot", "omarchy-capture-screenshot")
o.bind("CTRL + SHIFT + ALT + backslash", "Type timestamp", "sleep 0.2; wtype \"$(date +%y%m%d_%H%M%S)\"")
o.bind("CTRL + SHIFT + ALT + apostrophe", "Type date", "sleep 0.2; wtype \"$(date +%F)\"")

-- Send unmodified navigation keys, matching the Windows AutoHotkey shortcuts.
local function navigation_key(key)
  return function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "", key = key, state = "down" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = "", key = key, state = "up" }))
    end, { timeout = 10, type = "oneshot" })
  end
end

for _, mapping in ipairs({
  { "H", "Left", "Cursor left" },
  { "J", "Down", "Cursor down" },
  { "K", "Up", "Cursor up" },
  { "L", "Right", "Cursor right" },
  { "Y", "Home", "Line start" },
  { "O", "End", "Line end" },
  { "code:18", "Delete", "Delete forward" },
  { "code:19", "BackSpace", "Delete backward" },
}) do
  o.bind("CTRL + SHIFT + " .. mapping[1], mapping[3], navigation_key(mapping[2]), { repeating = true })
end

-- Navigate between windows with Vim-style keys in addition to Super + arrows.
o.bind("ALT + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("ALT + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("ALT + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("ALT + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))

-- Match Omarchy's per-monitor workspace shortcuts with Alt.
o.bind("ALT + D", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))
o.bind("ALT + S", "Toggle scratchpad", hl.dsp.workspace.toggle_special("scratchpad"))
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  o.bind("ALT + " .. key, "Switch to workspace " .. workspace, o.workspaces.focus(workspace))
  o.bind("ALT + SHIFT + " .. key, "Move window to workspace " .. workspace, o.workspaces.move_window(workspace))
end

o.bind("ALT + SHIFT + LEFT", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("ALT + SHIFT + RIGHT", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("ALT + SHIFT + UP", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("ALT + SHIFT + DOWN", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- Move floating windows by 25 logical pixels or swap tiled windows.
local floating_move_step = 25
for _, move in ipairs({
  { "H", -floating_move_step, 0, "left", "l" },
  { "J", 0, floating_move_step, "down", "d" },
  { "K", 0, -floating_move_step, "up", "u" },
  { "L", floating_move_step, 0, "right", "r" },
}) do
  o.bind("ALT + SHIFT + " .. move[1], "Move or swap window " .. move[4], function()
    local window = hl.get_active_window()
    if window and window.floating then
      hl.dispatch(hl.dsp.window.move({ x = move[2], y = move[3], relative = true, window = window }))
    elseif window then
      hl.dispatch(hl.dsp.window.swap({ direction = move[5] }))
    end
  end, { repeating = true })
end

-- Resize floating or tiled windows by 25 logical pixels per step.
local resize_step = 25
for _, resize in ipairs({
  { "Y", -resize_step, 0, "Decrease window width" },
  { "O", resize_step, 0, "Increase window width" },
  { "U", 0, -resize_step, "Decrease window height" },
  { "I", 0, resize_step, "Increase window height" },
}) do
  o.bind("ALT + SHIFT + " .. resize[1], resize[4], function()
    local window = hl.get_active_window()
    if window then
      hl.dispatch(hl.dsp.window.resize({ x = resize[2], y = resize[3], relative = true, window = window }))
    end
  end, { repeating = true })
end

-- Float at a comfortable size and center; press again to return to tiling.
local function toggle_floating_window()
  local window = hl.get_active_window()
  if not window then return end

  if window.floating then
    hl.dispatch(hl.dsp.window.float({ action = "off", window = window }))
  else
    hl.dispatch(hl.dsp.window.float({ action = "on", window = window }))
    hl.dispatch(hl.dsp.window.resize({
      x = 1000,
      y = 760,
      relative = false,
      window = window,
    }))
    hl.dispatch(hl.dsp.window.center({ window = window }))
  end
end
o.rebind("SUPER + T", "Toggle window floating/tiling", toggle_floating_window)
o.bind("ALT + T", "Toggle window floating/tiling", toggle_floating_window)

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })
