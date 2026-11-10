local config = require("config.config")

local overwrite_history = function()
	local f = io.open(config.path.appHistoryList, "w")
	if f then
		f:write("") -- truncates the file
		f:close()
	end
end

hl.on("hyprland.start", function()
	hl.exec_cmd(config.apps.authagent)
	hl.exec_cmd(config.rice.topbar)
	hl.exec_cmd(config.rice.idle)
	hl.exec_cmd(config.rice.wallpaper)
	hl.exec_cmd(config.rice.cursor)
	hl.exec_cmd(config.apps.goddess)
	overwrite_history()
end)
