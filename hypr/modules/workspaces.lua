require("common.programs")
local smw = require("plugins.split-monitor-workspaces")

smw.setup({
  workspace_count = 10,
  monitor_priority = { "eDP-1", },
})

for i = 1, smw.get_amount_of_workspaces() do
  local n = tostring(i)
  if n == "10" then n = "0" end
  hl.bind("SUPER + " .. n, smw.workspace(n)) -- these binds action on the current workspace thanks to smw
  hl.bind("SUPER + SHIFT + " .. n, smw.move_to_workspace(n))
  hl.bind("SUPER + SHIFT + ALT + " .. n, smw.move_to_workspace_silent(n))
end

-- Terminal workspace
hl.on("hyprland.start", function()
  hl.exec_cmd(terminal, { workspace = "special:terminal silent" })
end)
hl.bind("ALT + T", hl.dsp.workspace.toggle_special("terminal"))

-- Music workspace
hl.window_rule({
  name = "music-workspace",
  match = { title = "YouTube Music.*" },
  workspace = "special:music"
})
hl.bind("ALT + M", hl.dsp.workspace.toggle_special("music"))

-- Slack workspace
hl.on("hyprland.start", function()
  hl.exec_cmd("slack", { workspace = "special:slack silent" })
end)
hl.bind("ALT + S", hl.dsp.workspace.toggle_special("slack"))

-- Obsidian workspace
hl.on("hyprland.start", function()
  hl.exec_cmd("obsidian", { workspace = "special:obsidian silent" })
end)
hl.bind("ALT + N", hl.dsp.workspace.toggle_special("obsidian"))

-- Thunderbird workspace
hl.on("hyprland.start", function()
  -- Hack to get Thunderbird to wait for ProtonMail Bridge before starting
  -- otherwise Thunderbird throws message that it can't connect to my protonnmail
  hl.exec_cmd("sleep 5; thunderbird", { workspace = "special:thunderbird silent" })
end)
hl.bind("ALT + B", hl.dsp.workspace.toggle_special("thunderbird"))

hl.config({
  misc = {
    focus_on_activate = true, -- allow windows to focus, esp. when I need to switch workspaces
  },
})

-- allow windows to change focus e.g. when clicking link, but not when opening
hl.window_rule({
  match = {
    class = ".*"
  },
  no_initial_focus = true,
})
