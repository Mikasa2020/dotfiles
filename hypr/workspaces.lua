-- All numbered workspaces use the main display.
for i = 1, 10 do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = "DP-2",
        default = i == 1,
    })
end
