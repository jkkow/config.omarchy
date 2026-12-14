-- Learn how to configure Hyprland: https://wiki.hypr.land/Configuring/Start/

-- Omarchy's bootstrap keeps path setup out of this user config.
dofile((os.getenv("OMARCHY_PATH") or "/usr/share/omarchy") .. "/default/hypr/bootstrap.lua")

-- Disable all Omarchy default bindings. Add your own in hypr/bindings.lua.
-- omarchy_default_bindings = false
--
-- Or disable only bindings for Omarchy's preinstalled apps/web apps while
-- keeping core window-manager bindings:
-- omarchy_preinstalled_bindings = false

-- Load Omarchy defaults.
require("default.hypr.omarchy")

-- Put your personal overrides in these files. They're loaded after Omarchy's
-- defaults so package updates can improve the defaults without rewriting your
-- ~/.config/hypr files.
require("hypr.monitors")
require("hypr.input")
require("hypr.bindings")
require("hypr.looknfeel")
require("hypr.autostart")

-- Toggle config flags dynamically.
require("default.hypr.toggles")

-- Add any other personal Hyprland configuration below.
-- o.window("qemu", { workspace = "5" })

-- Keep the focused window visible in Omarchy's floating workspace layout.
hl.on("window.active", function(window)
  if window and window.floating and o.has_tag(window, "omarchy-floating-workspace") then
    hl.dispatch(hl.dsp.window.bring_to_top())
  end
end)

-- Float Obsidian Settings and its Community plugins window, not the vault.
o.window({ class = "^md\\.obsidian\\.Obsidian$", initial_title = "^(Settings|Community plugins) - .* - Obsidian.*$" }, {
  float = true,
  center = true,
  size = { 1000, 760 },
})
