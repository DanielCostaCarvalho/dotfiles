for i = 1, 10, 2 do
  hl.workspace_rule({ workspace = i, monitor = "HDMI-A-1" })
end

for i = 2, 10, 2 do
  hl.workspace_rule({ workspace = i, monitor = "DP-3" })
end
