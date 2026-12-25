--- Laptop integrated monitor config
hl.monitor({
    output   = "",
    mode     = "2560x1600@165.00Hz",
    position = "auto",
    scale    = "1.25",
})

--- Enable natural scroll for touchpad
hl.config({
    input = {
        touchpad = {
            natural_scroll = true,
        },
    },
})

--- Keep acceleration enabled for touchpad
hl.device({
    name = "syna2ba6:00-06cb:ce78-touchpad",
    accel_profile = "",
    sensitivity = 0.0,          -- range: -1.0 to 1.0
})
