-- Move the focused workspace to the next monitor (left to right), with wrap-around.
-- Reads the monitors on each call, so it works with any monitor set.
local M = {}

function M.to_next_monitor()
  local monitors = {}
  for _, monitor in ipairs(hl.get_monitors()) do
    if not monitor.is_mirror then
      table.insert(monitors, monitor)
    end
  end
  if #monitors < 2 then
    return
  end

  table.sort(monitors, function(a, b)
    if a.x ~= b.x then
      return a.x < b.x
    end
    return a.y < b.y
  end)

  local focused = hl.get_active_monitor()
  if not focused then
    return
  end

  for index, monitor in ipairs(monitors) do
    if monitor.id == focused.id then
      local next_monitor = monitors[index % #monitors + 1]
      hl.dispatch(hl.dsp.workspace.move({ monitor = next_monitor.name }))
      return
    end
  end
end

return M
