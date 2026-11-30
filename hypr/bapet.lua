-- BApet (Blue Archive Desktop Pet): https://github.com/kagdakj/BApet
-- Pets are frameless XWayland windows that the app moves around itself. These
-- rules make them overlays: floating, pinned to every workspace, no borders,
-- shadows, blur or Hyprland animations, and no focus stealing when they appear.
-- The app's dialogs (Add Pet, Settings) have other titles, so they stay normal windows.
local pet = { class = "^BlueArchiveDesktopPet$", title = "^Desktop Pet( — .*)?$", xwayland = true }

o.window(pet, {
  float = true,
  pin = true,
  border_size = 0,
  rounding = 0,
  no_shadow = true,
  no_blur = true,
  no_anim = true,
  no_dim = true,
  no_initial_focus = true,
})

-- Ghost mode. The app limits its clickable area with X11 SHAPE, but Hyprland
-- ignores that, so the whole pet window would catch clicks, transparent parts
-- included. By default every click goes through the pets. The "bapet-touch" tag
-- lets you drag and click them. `bapet-ghost` (SUPER+ALT+P or the bar menu)
-- switches between the two.
o.window(pet, { no_focus = true })
o.window({ class = "^BlueArchiveDesktopPet$", tag = "bapet-touch" }, { no_focus = false })

-- Omarchy's titlebars (the hyprbars plugin) go on every floating window, pets
-- included. Turn them off for pets, the same way Omarchy does for PiP. The plugin
-- may be missing or not loaded yet (it reloads the config once it is in), so
-- only add the rule when it is there.
if hl.plugin and hl.plugin.hyprbars then
  hl.window_rule({ match = { class = "^BlueArchiveDesktopPet$", title = "^Desktop Pet( — .*)?$" }, ["hyprbars:no_bar"] = true })
end

o.bind("SUPER + ALT + P", "Desktop pets: drag or click through", "bapet-ghost toggle")
