--!strict
-- NOTE: Only settings that differ from OmniWM's built-in defaults are listed.
-- OmniWM strips comments and expands defaults if rewritten from the GUI.
-- Durable intent documentation: modules/omniwm/default.nix (Nix comments survive).

local settings: OmniWMSettings = {
    appRules = {
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "com.mitchellh.ghostty",
            id = "7876C9EF-437E-4D4F-9C27-B1B02F4AABCE",
        },
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "com.superlogical.rex",
            id = "810226B5-BBDD-42ED-8B47-D9B01A09A667",
        },
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "com.apple.finder",
            id = "172A56FA-0C8F-46E5-A98B-F7886F0A3BCD",
        },
        {
            assignToWorkspace = "2",
            -- -> ai
            bundleId = "com.openai.codex",
            id = "6A31F08A-4051-4354-B439-42F4C71894A3",
            -- full width (Opt+Shift+F size) on first window
            initialContainerPrimarySpan = 1,
        },
        {
            assignToWorkspace = "2",
            -- -> ai
            bundleId = "com.meta.endo",
            id = "0A966745-3699-49B6-90D0-791DBF7F50AE",
            -- full width (Opt+Shift+F size) on first window
            initialContainerPrimarySpan = 1,
        },
        {
            bundleId = "com.eltima.cmd1.pro.mas",
            id = "4BA546DA-2875-4BEF-B13F-1539E833B1A0",
            minHeight = 550,
            minWidth = 950,
        },
        {
            bundleId = "com.google.Chrome",
            id = "486CEFA6-69AA-4A3C-AF27-BCD38F4F138B",
            -- full width (Opt+Shift+F size) on first window
            initialContainerPrimarySpan = 1,
            minHeight = 375,
            minWidth = 500,
        },
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "dev.zed.Zed",
            id = "979F05F4-FFA2-4EDD-B23F-08A9944C759F",
            minHeight = 240,
            minWidth = 360,
        },
        {
            bundleId = "com.apple.Safari",
            id = "81426D13-C1A5-475E-AFBC-00BBA05042D0",
            minHeight = 220,
            minWidth = 574,
        },
        {
            bundleId = "app.zen-browser.zen",
            id = "1CF39647-F30D-4E76-9686-79B551F1B094",
            minHeight = 495,
            minWidth = 500,
        },
        {
            bundleId = "org.mozilla.firefox",
            id = "005C00D3-F665-47F8-BDAE-D80790E9E46B",
            minHeight = 120,
            minWidth = 500,
        },
        {
            bundleId = "company.thebrowser.dia",
            id = "C21156B1-0224-4998-97E3-8F4FA65B9F3B",
            minHeight = 420,
            minWidth = 500,
        },
        {
            bundleId = "com.spotify.client",
            id = "2DE9390B-0DB4-4D0C-9ABA-06F76F1D4EA9",
            minHeight = 600,
            minWidth = 800,
        },
        {
            assignToWorkspace = "3",
            -- -> chan (Discord/Slack/Mail)
            bundleId = "com.hnc.Discord",
            id = "AF752D95-8497-4844-BE20-4C93E73BAEF2",
            minHeight = 500,
            minWidth = 800,
        },
        {
            assignToWorkspace = "3",
            -- -> chan (Discord/Slack/Mail)
            bundleId = "com.tinyspeck.slackmacgap",
            id = "AF63E92B-5C9C-48DD-A973-90351BA7E3BD",
            minHeight = 500,
            minWidth = 800,
        },
        {
            bundleId = "com.apple.MobileSMS",
            id = "552FB77D-BF0E-4737-90A6-B5BC6986C579",
            minHeight = 320,
            minWidth = 660,
        },
        {
            assignToWorkspace = "5",
            -- -> bg
            bundleId = "com.apple.Music",
            id = "D296E3F9-1D14-4A40-BCB5-C03969FD4FD5",
        },
        {
            assignToWorkspace = "3",
            -- -> chan (Discord/Slack/Mail)
            bundleId = "com.apple.mail",
            id = "D0B26E0D-1552-4E09-96F8-754FA607B494",
        },
        {
            assignToWorkspace = "8",
            -- -> 8
            bundleId = "jp.kiok.nani",
            id = "1D068E42-CC84-40E9-A1BB-41C6C4C2B2EA",
        },
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "com.google.Chrome.app.lodlkdfmihgonocnmddehnfgiljnadcf",
            id = "4DE96FE7-6A65-4A5D-A776-5D2F7A98E6E5",
        },
        {
            assignToWorkspace = "1",
            -- -> dev
            bundleId = "com.stablyai.orca",
            id = "8FD67A33-DE4A-4D83-8606-13D04F81E98C",
            -- full width (Opt+Shift+F size) on first window
            initialContainerPrimarySpan = 1,
        },
    },
    focus = {
        followsMouse = true,
        moveMouseToFocusedWindow = true,
    },
    general = {
        -- intentional: update checks off
        updateChecksEnabled = false,
    },
    monitors = {
        ranking = {
            {
                displayUUID = "026A969B-794C-4106-B243-5AC8EE18AA31",
                name = "HP 24fw",
            },
            {
                displayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                name = "内蔵Retinaディスプレイ",
            },
        },
    },
    niri = {
        edgePeekPercent = 3,
        -- intentional: lone windows follow container span (default "fill")
        singleWindowFit = "container_primary_span",
    },
    routing = {
        arrangements = {
            {
                id = "0B672B77-DA02-496D-8C5A-1EEFFB1EAA1A",
                monitors = {
                    {
                        gridColumn = 0,
                        gridRow = 0,
                        monitorDisplayUUID = "026A969B-794C-4106-B243-5AC8EE18AA31",
                        monitorName = "HP 24fw",
                    },
                    {
                        gridColumn = 1,
                        gridRow = 0,
                        monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                        monitorName = "内蔵Retinaディスプレイ",
                    },
                },
            },
        },
        mode = "custom",
    },
    statusBar = {
        showWorkspaceName = true,
        useWorkspaceId = true,
    },
    workspaceBar = {
        height = 33,
        hideEmptyWorkspaces = true,
        notchMode = "off",
        reserveLayoutSpace = true,
        systemStatsButton = true,
    },
    workspaces = {
        {
            -- intentional: shown as "dev" (raw name 1)
            displayName = "dev",
            id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "1",
        },
        {
            -- intentional: shown as "ai" (raw name 2)
            displayName = "ai",
            id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "2",
        },
        {
            id = "BEB842B5-E894-4791-9FD1-397C3CDD3538",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "3",
        },
        {
            id = "248AA883-2261-4D45-943C-79C0E46A232B",
            layoutType = "niri",
            monitorAssignment = {
                type = "main",
            },
            name = "4",
        },
        {
            -- intentional: shown as "bg" (raw name 5)
            displayName = "bg",
            id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "5",
        },
        {
            displayName = "❤️",
            id = "5953F2BF-A378-4266-91B2-287174C4FA4D",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "6",
        },
        {
            displayName = "🚀",
            id = "A7D5E104-6985-4516-8ED5-07F144F2A33D",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "7",
        },
        {
            id = "0E18F6B0-345A-4078-8B21-33641F07A861",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "8",
        },
        {
            id = "8D4D711C-2B2F-4FEC-86BF-FA952037738A",
            layoutType = "niri",
            monitorAssignment = {
                type = "secondary",
            },
            name = "9",
        },
    },
}
return settings
