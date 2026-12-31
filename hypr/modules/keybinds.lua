require("common.programs")

-- See https://wiki.hypr.land/Configuring/Keywords/

-- Power stuff
hl.bind("SUPER + CTRL + SHIFT + X", hl.dsp.exec_cmd("shutdown now"))
hl.bind("SUPER + CTRL + SHIFT + R", hl.dsp.exec_cmd("shutdown -r now"))

hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd(menu), { release = true })

-- Example binds, see https://wiki.hypr.land/Configuring/Binds/ for more
hl.bind("SUPER + L", hl.dsp.exec_cmd(lockscreen))
hl.bind("SUPER + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.kill())
hl.bind("SUPER + F", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + A", hl.dsp.window.float())
hl.bind("SUPER + P", hl.dsp.window.pin())
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(screenshot))

hl.bind("SUPER + I", hl.dsp.exec_cmd(editor .. " ~/.dotfiles"))
hl.bind("SUPER + SHIFT + I", hl.dsp.exec_cmd(editor .. " ~/.nixos"))

-- Move focus with SUPER + arrow keys
hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

hl.bind("SUPER + TAB", hl.dsp.exec_cmd("qs ipc -c overview call overview toggle"))

-- Example special workspace (scratchpad)
-- hl.bind("SUPER + S",     hl.dsp.workspace.toggle_special("magic"))
-- hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Zoom
hl.bind("SUPER + mouse_up", hl.dsp.exec_cmd("pypr zoom ++0.4"))
hl.bind("SUPER + mouse_down", hl.dsp.exec_cmd("pypr zoom --0.4"))
-- reduces delay to consume scroll events as binds. prevents scrolling during zoom
hl.config({
  binds = {
    scroll_event_delay = 0
  }
})

-- Move between workspaces with mouse tilt
hl.bind("SUPER + mouse_left", hl.dsp.focus({ workspace = "m-1" }))
hl.bind("SUPER + mouse_right", hl.dsp.focus({ workspace = "m+1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Bind super + middle click to closing a window
local close_window_under_cursor = function()
  -- local windows = hl.get_windows()

  local workspace = hl.get_active_workspace()
  local special_workspace = hl.get_active_special_workspace()

  if special_workspace ~= nil then
    workspace = special_workspace
  end

  local windows = hl.get_workspace_windows(workspace)

  local pinned_windows = {}
  local floating_windows = {}
  local tiled_windows = {}

  for _, window in ipairs(windows) do
    if window.pinned then
      table.insert(pinned_windows, window)
    elseif window.floating then
      table.insert(floating_windows, window)
    else
      table.insert(tiled_windows, window)
    end
  end

  local sort_window_by_focus_id = function(window1, window2)
    return window1.focus_history_id < window2.focus_history_id
  end
  table.sort(pinned_windows, sort_window_by_focus_id)
  table.sort(floating_windows, sort_window_by_focus_id)
  table.sort(tiled_windows, sort_window_by_focus_id)

  local windows = {}
  for _, window_list in ipairs({ pinned_windows, floating_windows, tiled_windows }) do
    for _, window in ipairs(window_list) do
      table.insert(windows, window)
    end
  end

  local is_window_under_cursor = function(window)
    local pos = window.at
    local size = window.size

    local min_x, min_y = pos.x, pos.y
    local max_x, max_y = min_x + size.x, min_y + size.y

    local cursor_pos = hl.get_cursor_pos()

    return (
      cursor_pos.x >= min_x and cursor_pos.x <= max_x
      and cursor_pos.y >= min_y and cursor_pos.y <= max_y
    )
  end

  local window_under_cursor = nil
  for _, window in ipairs(windows) do
    if is_window_under_cursor(window) then
      window_under_cursor = window
      break
    end
  end

  if window_under_cursor == nil then
    hl.notification.create({
      text = string.format("No window under cursor."),
      timeout = 5000,        -- Display duration in milliseconds
      position = "top right" -- Optional: position of the notification
    })

    return
  end

  hl.dispatch(hl.dsp.window.close({ window = "address:" .. window_under_cursor.address }))
end
hl.bind("SUPER + mouse:274", close_window_under_cursor)

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
