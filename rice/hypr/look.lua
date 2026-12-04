-- Hello Kitty rice: Hyprland look
-- Loaded last (as custom/rice.lua), so everything here wins over your own general.lua.
-- Palette: night #1A0D13, berry #321A25, bow #FF3B5C, plum edge #5C2E40, pink #FF8FB1, nose #FFD54F

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 14,
        border_size = 3,
        col = {
            -- solid bow red on the focused window, soft plum on the rest (no animated border)
            active_border = "rgb(FFB5E8)",
            inactive_border = "rgb(A8D8EA)",
        },
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 0.88,
        fullscreen_opacity = 1.0,
        dim_inactive = true,
        dim_strength = 0.08,
        dim_special = 0.3,
        blur = {
            enabled = true,
            new_optimizations = true,
            xray = false,
            size = 8,
            passes = 3,
            noise = 0.02,
            contrast = 0.95,
            brightness = 0.9,
            vibrancy = 0.25,
        },
        -- soft pink glow instead of a hard shadow
        shadow = {
            enabled = false,
            range = 10,
            render_power = 2,
            sharp = false,
            offset = { 0, 5 },
            color = "rgba(FBD3E955)",
        },
    },
    misc = {
        background_color = "rgba(1A0D13FF)",
    },
})

-- Bouncy "boing" pop for windows, gentle fades, calm workspace slide
hl.curve("kittyBoing", { type = "bezier", points = { { 0.22, 1.6 }, { 0.36, 1 } } })
hl.curve("kittySoft", { type = "bezier", points = { { 0.25, 0.9 }, { 0.3, 1 } } })
hl.curve("kittyBye", { type = "bezier", points = { { 0.5, 0 }, { 0.9, 0.5 } } })
hl.curve("kittyLinear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.2, bezier = "kittyBoing", style = "popin 70%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.6, bezier = "kittyBye", style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.4, bezier = "kittySoft", style = "slide" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3.0, bezier = "kittySoft" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 2.6, bezier = "kittyBye" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3.0, bezier = "kittyBoing", style = "popin 85%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5.0, bezier = "kittySoft", style = "slidefade 20%" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "kittySoft" })
hl.animation({ leaf = "borderangle", enabled = false, speed = 1, bezier = "kittyLinear" })
