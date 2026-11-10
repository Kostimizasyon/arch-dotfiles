local config = require("config.config")

hl.env("XCURSOR_SIZE", config.rice.cursorSize)
hl.env("HYPRCURSOR_SIZE", config.rice.cursorSize)

hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
