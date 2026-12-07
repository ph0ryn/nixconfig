-- Restores the original bar colors from wallpaper.toml [dark] (light text/border
-- #F0DFD7 and accent #FFB68E), because OmniWM retired appearance.mode = "dark"
-- and now follows macOS Light mode.
local palette = {
    background = "#1A120D",
    surface = "#271E19",
    elevatedSurface = "#322823",
    foreground = "#F0DFD7",
    secondaryForeground = "#D7C2B9",
    mutedForeground = "#9F8D84",
    border = "#52443C",
    accent = "#FFB68E",
    accentForeground = "#532201",
    error = "#FFB4AB",
    focus = "#FFB68E",
    shadow = "#000000",
    highestSurface = "#3D332E",
    accentContainer = "#6F3714",
    accentContainerForeground = "#FFDBCA",
    secondaryAccent = "#E6BEAB",
    secondaryContainer = "#5C4132",
    secondaryContainerForeground = "#FFDBCA",
    tertiaryAccent = "#CEC991",
    tertiaryContainer = "#4B481D",
    tertiaryContainerForeground = "#EAE5AB",
}

return {
    light = palette,
    dark = palette,
}
