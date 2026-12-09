.pragma library

// Fixed official palette colors: https://catppuccin.com/palette/
// Map Catppuccin roles to the shell's Material color roles without wallpaper tinting.
function colors(dark) {
    const p = dark ? {
        base: "#1e1e2e", mantle: "#181825", crust: "#11111b",
        surface0: "#313244", surface1: "#45475a", surface2: "#585b70",
        overlay0: "#6c7086", overlay2: "#9399b2",
        text: "#cdd6f4", subtext: "#bac2de",
        mauve: "#cba6f7", blue: "#89b4fa", pink: "#f5c2e7",
        red: "#f38ba8", green: "#a6e3a1"
    } : {
        base: "#eff1f5", mantle: "#e6e9ef", crust: "#dce0e8",
        surface0: "#ccd0da", surface1: "#bcc0cc", surface2: "#acb0be",
        overlay0: "#9ca0b0", overlay2: "#7c7f93",
        text: "#4c4f69", subtext: "#5c5f77",
        mauve: "#8839ef", blue: "#1e66f5", pink: "#ea76cb",
        red: "#d20f39", green: "#40a02b"
    };
    const result = {
        background: p.base, onBackground: p.text,
        surface: p.base, surfaceDim: dark ? p.base : p.crust,
        surfaceBright: dark ? p.surface1 : p.base,
        surfaceContainerLowest: dark ? p.crust : p.base,
        surfaceContainerLow: p.mantle, surfaceContainer: p.base,
        surfaceContainerHigh: p.surface0, surfaceContainerHighest: p.surface1,
        onSurface: p.text, surfaceVariant: p.surface0, onSurfaceVariant: p.subtext,
        inverseSurface: p.text, inverseOnSurface: p.base,
        outline: p.overlay2, outlineVariant: p.surface2,
        shadow: p.crust, scrim: p.crust, surfaceTint: p.mauve,
        inversePrimary: dark ? "#8839ef" : "#cba6f7"
    };
    const accents = { primary: p.mauve, secondary: p.blue, tertiary: p.pink,
                      error: p.red, success: p.green };
    for (const role in accents) {
        const title = role[0].toUpperCase() + role.slice(1);
        result[role] = accents[role];
        result["on" + title] = p.base;
        result[role + "Container"] = p.surface0;
        result["on" + title + "Container"] = accents[role];
        if (role === "error" || role === "success") continue;
        result[role + "Fixed"] = accents[role];
        result[role + "FixedDim"] = accents[role];
        result["on" + title + "Fixed"] = p.crust;
        result["on" + title + "FixedVariant"] = p.base;
    }
    return result;
}
