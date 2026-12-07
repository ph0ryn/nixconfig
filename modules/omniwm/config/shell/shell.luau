-- OmniShell bar overrides for the Default style.
-- Values matching the style/built-in defaults are omitted on purpose.

return {
    profiles = {
        default = {
            center = {},
            leading = {
                "omniwm",
                "workspaces",
            },
            -- intentional: keep original bright text/border colors (#F0DFD7 / #FFB68E)
            -- after OmniWM retired appearance.mode = "dark"
            theme = "bar",
            trailing = {
                "system-stats",
            },
            widgets = {
                omniwm = {
                    iconColor = "#F0DFD7",
                },
            },
            workspaceBar = {
                barBorder = "foreground/0.85",
                barFill = "surface/0.7",
                fullWidth = false,
                position = "belowMenuBar",
                showFloatingWindows = true,
            },
        },
    },
}
