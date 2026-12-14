--!nonstrict
-- Mullvad tunnel state in the bar. Polls `mullvad status -v` every few
-- seconds: a plain shield while connected, a red one for anything else
-- (disconnected, blocked by lockdown, daemon down). Hover for details.

local POLL_MS = 4000
local busy = false

local function trim(s)
  return (s:match("^%s*(.-)%s*$"))
end

local function show(glyph, color, tooltip)
  barWidget.setGlyph(glyph)
  barWidget.setGlyphColor(color)
  barWidget.setTooltip(tooltip)
end

-- `mullvad status -v` prints the state on the first line, then indented
-- "Key:   value" lines, e.g.
--   Connected
--       Relay:              ch-zrh-wg-002 (193.32.127.70:54769/UDP)
--       Visible location:   Switzerland, Zurich. IPv4: 193.32.127.167
local function parse(stdout)
  local state, fields = nil, {}
  for line in stdout:gmatch("[^\n]+") do
    if state == nil then
      state = trim(line)
    else
      local key, value = line:match("^%s+([^:]+):%s+(.+)$")
      if key then fields[key] = trim(value) end
    end
  end
  return state or "", fields
end

local function render(result)
  busy = false
  if result.timedOut or result.exitCode ~= 0 then
    show("shield-exclamation", "error", "Mullvad: daemon not responding")
    return
  end

  local state, f = parse(result.stdout)
  local rows = { { key = "Mullvad", value = state } }
  local relay = f["Relay"]
  if relay then table.insert(rows, { key = "Server", value = (relay:gsub("%s*%(.*%)$", "")) }) end
  local visible = f["Visible location"]
  if visible then
    local place, ip = visible:match("^(.-)%.%s*IPv4:%s*(%S+)")
    table.insert(rows, { key = "Location", value = place or visible })
    if ip then table.insert(rows, { key = "IP", value = ip }) end
  end
  if f["Features"] then table.insert(rows, { key = "Features", value = f["Features"] }) end

  if state == "Connected" then
    show("shield-check", "on_surface", rows)
  elseif state == "Connecting" or state == "Disconnecting" then
    show("shield", "on_surface_variant", rows)
  else
    show("shield-x", "error", rows)
  end
end

function update()
  if busy then return end
  busy = true
  noctalia.runAsync({ "mullvad", "status", "-v" }, render, 3000)
end

show("shield", "on_surface_variant", "Mullvad: checking…")
noctalia.setUpdateInterval(POLL_MS)
update()
