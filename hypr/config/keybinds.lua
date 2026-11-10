local config = require("config.config")

---------------------
---- KEYBINDINGS ----
---------------------
local mainMod = "SUPER"
local secondMod = mainMod .. "+ SHIFT"
local thirdMod = secondMod .. "+ ALT"

---- APP LAUNCH ----

-- Nvim into config paths
hl.bind(mainMod .. " + C + H", hl.dsp.exec_cmd(config.apps.nvim .. config.path.hyprConfig))
hl.bind(mainMod .. " + C + Q", hl.dsp.exec_cmd(config.apps.nvim .. config.path.qsConfig))
hl.bind(mainMod .. " + C + G", hl.dsp.exec_cmd(config.apps.nvim .. config.path.ghosttyConfig))

-- Launch apps
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(config.apps.todo))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(config.apps.fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(config.apps.browser))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(config.apps.whatsapp))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(config.apps.linkedin))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(config.apps.music))

hl.bind(secondMod .. " + B", hl.dsp.exec_cmd(config.apps.schoolBrowser))
hl.bind(secondMod .. " + T", hl.dsp.exec_cmd(config.apps.tmuxTerminal))

hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(config.apps.nvim))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(config.rice.copyhistory))

-- Launch and unlaunch QS
hl.bind(mainMod .. "+ Q + S", hl.dsp.exec_cmd(config.rice.topbar))
hl.bind(secondMod .. "+ Q + S", hl.dsp.exec_cmd("pkill qs"))

--App launchers
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(config.apps.appMenu))
hl.bind(secondMod .. " + space", hl.dsp.exec_cmd(config.apps.cmdMenu))

hl.bind(mainMod .. " + Q", config.func.store_delete)
hl.bind("ALT + F4", config.func.store_delete)

-- Suspend pc
hl.bind(secondMod .. " + L", hl.dsp.exec_cmd("hyprlock"))

-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd(config.commands.screenshot))
hl.bind(secondMod .. " + S", hl.dsp.exec_cmd(config.commands.screenshot))

-- Goat our queen
hl.bind(secondMod .. " + C", hl.dsp.exec_cmd(config.apps.goddess))

---- WINDOW SETUP ----

-- hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- split
hl.bind(mainMod .. " + S", hl.dsp.layout("togglesplit"))
-- Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(secondMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind("ALT + TAB", config.func.swap_screen(hl.dsp.window.cycle_next({ next = true })))
hl.bind("ALT + SHIFT + TAB", config.func.swap_screen(hl.dsp.window.cycle_next({ next = false })))

---- WORKSPACE MANAGEMENT ---
local vimDir = { "h", "l", "k", "j" }
-- Move focus with mainMod + arrow keys + vim keys
for i, direction in ipairs({ "left", "right", "up", "down" }) do
	hl.bind(mainMod .. " + " .. direction, config.func.swap_screen(hl.dsp.focus({ direction = direction })))
	hl.bind(mainMod .. " + " .. vimDir[i], config.func.swap_screen(hl.dsp.focus({ direction = direction })))
end

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	-- Switch workspaces with mainMod + [0-9]
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	-- Move active window to a workspace with mainMod + SHIFT + [0-9]
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
