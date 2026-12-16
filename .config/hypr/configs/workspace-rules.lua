for i = 1, 10, 2 do
  hl.workspace_rule({ workspace = i, monitor = "HDMI-A-1" })
end

for i = 2, 10, 2 do
  hl.workspace_rule({ workspace = i, monitor = "DP-3" })
end

hl.window_rule({
  name = "3monitores",
  match = {
    title = "(Euro Truck Simulator 2)|(BeamNG.drive.*)",
  },
  float = true,
  pin = true,
  center = true,
  size = { 5760, 1080 },
  move = { 0, 0 },
  fullscreen_state = 3,
  content = "game",
})
